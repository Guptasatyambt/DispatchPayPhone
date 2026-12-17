# Voice commands: architecture and how we got here

This document covers milestones 14 (voice commands) and 15 (on-phone speech-to-text). The first part describes how voice works today. The second part lists every approach we tried or considered, and why we moved on from each.

---

## Part 1. The architecture today

### 1.1 The idea in one paragraph

The member says (or types) one thing to do, in Hindi or English. The phone turns the speech into text **on the phone**: no audio ever leaves it, and none is kept. The text lands in an ordinary text box, where the member can check and edit it. The app then sends the **text** to the backend. The backend turns the text into a *proposal*: who, what, how many and when, plus exactly what will happen. Nothing happens until the member confirms that exact proposal. Orders and dispatches made by voice are created as drafts.

```
 ┌──────────────────────── phone ────────────────────────┐      ┌──────── backend (M11) ────────┐
 │                                                        │      │                               │
 │  mic ─► AudioCapture ─► Float32 samples (memory only)  │      │                               │
 │              │                                         │      │                               │
 │              ▼                                         │      │                               │
 │        SpeechEngine (whisper.cpp via FFI, isolate)     │      │                               │
 │              │ text                                    │      │                               │
 │              ▼                                         │      │                               │
 │   text box on VoiceScreen  ◄── member edits / types    │      │                               │
 │              │ Send                                    │      │                               │
 │              ▼                                         │ text │                               │
 │        VoiceRepository.submit ─────────────────────────┼─────►│ POST /v1/voice-commands       │
 │                                                        │      │   (RECEIVED)                  │
 │        VoiceCommandScreen polls (1,2,4,8,15 s) ◄───────┼──────┤ GET  /v1/voice-commands/{id}  │
 │          proposal + open questions                     │      │   NEEDS_CLARIFICATION /       │
 │          answers ──────────────────────────────────────┼─────►│   READY_TO_CONFIRM / ...      │
 │          Confirm (revision + hash) ────────────────────┼─────►│ POST …/clarifications         │
 │          result link (order, dispatch, receipt…)       │      │ POST …/confirm  → EXECUTED    │
 │                                                        │      │ POST …/cancel   → CANCELLED   │
 └────────────────────────────────────────────────────────┘      └───────────────────────────────┘
```

Speech-to-text and the command itself are separate on purpose. The backend only ever sees text, so typing, speaking and "speak then correct" all follow one path. And whatever engine sits behind the Speak button can be swapped without touching the command flow.

### 1.2 Where the code lives

| Layer | File | What it does |
|---|---|---|
| Command data | `lib/features/voice/data/voice_repository.dart` | `VoiceRepository` sends, reads, clarifies, confirms and cancels. It holds the status constants (`VoiceStatus`), the poll delays and `typedAsrVersion = 'keyboard'`. `VoiceHistory` keeps recent commands per user and business (at most 20, in preferences). |
| Command screens | `lib/features/voice/presentation/voice_screen.dart` | `VoiceScreen` has the language switch, the speech panel, the text box, Send and the recent list. `VoiceCommandScreen` polls, shows the proposal and its open questions, and handles confirm, cancel, the result link and the end states. |
| Command texts | `lib/features/voice/presentation/voice_texts.dart` | Status chips and intent labels, effect and slot texts. Unknown names fall back to readable labels. |
| Speech models | `lib/features/speech/data/speech_model.dart` | The three model choices, with size, SHA-256 and URL. Also the default (`base-q5_1`), the locale → whisper language mapping, and the per-language prompt. |
| Model files | `lib/features/speech/data/model_store.dart` | Download that continues after a break, a checksum check before use, delete, the chosen model, and the Wi-Fi check. |
| Microphone | `lib/features/speech/data/audio_capture.dart` | `RecordAudioCapture` streams PCM into memory, with a level meter and a 30 s limit. The provider hands out a factory: the speech panel owns its recorder. `MicPermission` covers status, the request and opening Settings. |
| PCM helpers | `lib/features/speech/data/pcm.dart` | PCM16 → float samples, and a WAV reader (used by the benchmark). |
| Engine | `lib/features/speech/data/whisper_engine.dart` | `SpeechEngine` interface and the `WhisperEngine` FFI implementation: load, transcribe on an isolate, cancel, release. |
| Speech UI | `lib/features/speech/presentation/speech_panel.dart` | The Speak flow and its states: permission, download, getting ready, recording, writing down. Also reacts to app pause and low memory. |
| Speech settings | `lib/features/speech/presentation/speech_models_screen.dart` | Choose a model and delete downloads. |
| Native bridge | `android/app/src/main/cpp/dp_speech.c` | A small C API over whisper.cpp. |
| Native build | `android/app/src/main/cpp/CMakeLists.txt`, `android/app/build.gradle.kts` | Builds whisper.cpp and ggml for arm64-v8a, always optimised. |
| Vendored engine | `third_party/whisper.cpp/` | whisper.cpp v1.9.6, trimmed to the library: no examples, tests, bindings or models. |
| Measurements | `integration_test/speech_benchmark_test.dart` | On-phone benchmark: time, memory and word error rate per clip. |
| Tests | `test/features/voice/voice_test.dart`, `test/features/speech/speech_test.dart` | Fakes for the backend, engine, microphone, permission and model store. |

### 1.3 The command flow (milestone 14)

1. **Send.** `POST /v1/voice-commands` with `transcript`, `locale` (`hi-IN` / `en-IN`), `capturedAt` (UTC, when the member started saying it), `asrVersion` and `clientOperationId`.
   - `clientOperationId` comes from `CommandKey.keyFor(['voice', text, locale])`. If the answer is lost and the member sends again, the backend returns the **same** command instead of making a second one.
   - This request carries **no** `Idempotency-Key` header, because the backend dedupes on `clientOperationId`. That is why `^/v1/voice-commands$` is listed in `_commandsWithoutKey` in `lib/core/api/interceptors.dart`. Without it, our own guard interceptor refused the request.
2. **Wait for the proposal.** While the status is `RECEIVED`, `VoiceCommandScreen` checks again after 1, 2, 4, 8 and 15 s (about 30 s in all). After that it shows "Check again".
3. **Proposal.** It shows the slots (customer, products, quantities, dates), an effect card ("creates a draft order…") and any open items:
   - `PICK`: choose one of the backend's candidates (chips).
   - `VALUE`: type a value.
   - `RESTATE`: say it again.
4. **Clarify.** `POST …/clarifications` with the proposal's `revision` and the answers. A stale revision gets `VERSION_CONFLICT`: the app shows "The proposal changed" and reloads.
5. **Confirm.** `POST …/confirm` with the exact `revision` and `hash` the member saw, and an `Idempotency-Key`. When the answer is lost (network or timeout), the key is **kept**, so confirming again cannot create a second draft. After a definite answer, the key is reset.
6. **Results and end states.**
   - `EXECUTED`: a link to what was created.
   - `ANSWERED`: shows the answer to a question.
   - `NEEDS_SPLIT`, `UNSUPPORTED`, `FAILED` and `EXPIRED`: say why, and offer "Edit and send again".
   - `CANCELLED`: says nothing was created.
7. **Access.** The mic button and the menu entry show only to members who are allowed voice commands. Result links show only when the member can read that kind of record.

### 1.4 Speech-to-text on the phone (milestone 15)

**The Speak flow** (`SpeechPanel`):

1. **Engine check.** If the engine cannot run on this phone (not 64-bit ARM, or the library would not load), the panel says so and only typing is offered.
2. **Microphone.** On the first use, a dialog explains that audio stays on the phone and is not kept, then the app asks for permission. If permission was refused for good, it offers Settings instead.
3. **Model.** If the chosen model isn't downloaded, the app shows its size, warns on mobile data, and downloads it with progress and Cancel. It verifies the SHA-256, then keeps the file in app-private storage.
4. **Load** the model into native memory, if it isn't loaded already.
5. **Record** into memory, with a timer and a level meter, and Done / Discard buttons. Recording stops by itself at 30 s.
6. **Transcribe** on a background isolate, with Cancel. Clips under 0.5 s are rejected as "too short". Output like `[BLANK_AUDIO]` counts as "nothing heard".
7. **Fill the box.** The text is appended to the text box. The panel remembers that it came from speech, and the command is then sent with `asrVersion = whisper.cpp-<version>/<model id>`. Editing the text keeps that label; clearing the box resets it to `keyboard`.

**Lifecycle rules:**
- **App goes to the background while recording:** the recording is discarded and the member is told.
- **Low memory while idle:** the model is freed.
- **Leaving the voice screen:** the model is freed; it loads again next time, in about 150 ms.

**The engine** (`WhisperEngine` + `dp_speech.c`):

- **C API.** `dps_init(path)`, `dps_transcribe(ctx, samples, n, language, prompt, threads, cancel*, out, cap)`, `dps_free(ctx)`, `dps_version()` and `dps_device_count()`.
- **Off the UI thread.** Heavy calls run in `Isolate.run`. The model context, audio buffer, output buffer and cancel flag live in native memory and are passed to the isolate **by address**, so neither the model nor the audio is copied between isolates.
- **Cancel.** It sets a shared `int32` flag that whisper reads in `abort_callback` and `encoder_begin_callback`.
- **Decoding settings.** Greedy decoding, `no_context`, `no_timestamps` and `suppress_blank`.
  - `single_segment` with `max_tokens = 96`: a command is one short sentence, and the cap stops whisper's occasional repeating loop.
  - Threads: `min(4, cores − 2)`, so the screen stays smooth.
- **Prompt per language** (`whisperPrompt`):
  - Hindi (`hi`): a short Devanagari sentence of trade words.
  - English (`en`): the same in Roman Hinglish.
  - This keeps Hindi out of Urdu script and steers Hinglish toward Roman spellings.
- **Text decoding** is lenient (`allowMalformed`), because whisper can split a Devanagari character across two pieces.

**The native build:**

- **What is built.** whisper.cpp and ggml as shared libraries, with `GGML_BACKEND_DL` and `GGML_CPU_ALL_VARIANTS`. That builds seven CPU variants (ARMv8.0 up to ARMv9.2 with SME), and at run time ggml loads the best one the phone supports.
- **Finding the variants.** `dp_speech.c` uses `dladdr` to find its own install folder and calls `ggml_backend_load_all_from_path` on it. This needs the libraries unpacked on install: `packaging.jniLibs.useLegacyPackaging = true`.
- **Build settings:**
  - Only `arm64-v8a` is built (`externalNativeBuild.cmake.abiFilters`).
  - `ANDROID_STL=c++_shared`, because several C++ libraries share one runtime.
  - Always `-O3 -DNDEBUG`, even in debug app builds.
  - `WHISPER_BUILD_IS_DEV=OFF`, so the reported version is `1.9.6`.
- **Size.** It adds about 8 MB of native libraries.

**Models** (downloaded from Hugging Face `ggerganov/whisper.cpp`, checked by SHA-256):

| Choice | File | Size | Time per clip on RMX3241 | Notes |
|---|---|---|---|---|
| Fast | ggml-tiny-q5_1.bin | 32 MB | ~2 s | Poor on Hinglish |
| Balanced (default) | ggml-base-q5_1.bin | 60 MB | ~4 s | Best trade-off measured |
| Most accurate | ggml-small-q5_1.bin | 190 MB | ~15 s | Too slow for mid-range phones |

The full numbers are in `milestonechart.md` under "Speech measurements".

---

## Part 2. What we tried, and why we changed

Each entry gives what we started with, what went wrong (or what we weighed), and what replaced it.

### 2.1 Voice before speech: typed transcripts first

- **Plan:** build the whole command flow (milestone 14) before any speech engine existed, with the transcript typed into a text box and `asrVersion = 'keyboard'`.
- **Why:** speech was the riskiest part of phase 1. Decoupling meant the backend flow, permissions, idempotency and every end state could be built, tested and shipped without waiting for it. It also means a phone that can't run speech still has voice commands.
- **Kept:** the text box stays the single source of truth. Speech only fills it.

### 2.2 The send request was rejected by our own interceptor

- **First version:** `submit` went through the normal client like every other command.
- **Problem:** `IdempotencyGuardInterceptor` refuses any POST without an `Idempotency-Key` header. The generated `voiceCommandSubmit` has no such header, because the backend dedupes on `clientOperationId` in the body. Every voice test failed with `IDEMPOTENCY_KEY_REQUIRED`.
- **Change:** we exempted `^/v1/voice-commands$` in `_commandsWithoutKey`. `clientOperationId` comes from `CommandKey` and is kept across retries, which gives the same protection.

### 2.3 Choosing a speech engine

| Option | Verdict | Why |
|---|---|---|
| Android's built-in `SpeechRecognizer` / Google speech | Not used | Usually sends audio to Google's servers, which breaks the "no audio leaves the phone" promise. Hindi offline packs vary by phone, and the result isn't reproducible across devices. |
| Server-side speech-to-text (send audio to our backend) | Not used, kept as a fallback idea | Uploading audio is against the plan's privacy rule, needs network, and adds cost. Worth revisiting only if on-phone numbers stay bad. |
| A ready-made Flutter whisper plugin | Considered, not adopted | Fast to start, but we needed control the plugins didn't clearly give: cancel mid-transcription, explicit release on low memory, our own download with checksum and Wi-Fi warning, model choice, and the exact whisper version (for `asrVersion`). We would also have been tied to the plugin's update pace for whisper.cpp fixes. |
| **Our own FFI bridge to whisper.cpp** | **Chosen** | A ~150-line C file, with full control over threads, cancel, prompt, decoding limits and memory, and the same code path in the benchmark and the app. |

### 2.4 Building whisper.cpp for Android: three attempts at the CPU question

**Attempt A: copy the official Android example's CMake.**
- whisper.cpp's `examples/whisper.android` builds two libraries, one with `-march=armv8.2-a+fp16` and one plain, each pulling in ggml through `FetchContent`. Java then picks one by reading `/proc/cpuinfo`.
- **Rejected:** both libraries share one `ggml` target, so the two sets of `-march` flags pile onto the same target. It also compiles whisper sources by hand, which breaks whenever upstream changes its file list, and it needs our own CPU detection.

**Attempt B: one build with a fixed architecture** (`GGML_CPU_ARM_ARCH=armv8.2-a+fp16+dotprod`).
- Simple and fast on the test phone.
- **Rejected:** older budget phones still common in India (Cortex-A53 chips such as the Helio G25/G35 or Snapdragon 450) lack these instructions, and the app would **crash with SIGILL** the moment speech loaded. Building for plain ARMv8 instead would make every phone slow.

**Attempt C, chosen: ggml's own run-time CPU variants** (`GGML_BACKEND_DL=ON`, `GGML_CPU_ALL_VARIANTS=ON`).
- ggml builds `libggml-cpu-android_armv8.0_1.so` … `armv9.2_2.so` and scores them on the phone at run time, so the right one is picked without our own detection.
- This needed three extra pieces:
  1. Shared libraries and `c++_shared`.
  2. Unpacked native libraries (`useLegacyPackaging`), because ggml searches a folder for the variants.
  3. A way to find that folder from C: `dladdr` on our own function gives the path, so no platform channel or Kotlin code is needed.
- On the RMX3241 (which has the FP16 and dot-product features) it loads an ARMv8.2 variant. Old phones get the ARMv8.0 one instead of a crash.

### 2.5 Recording: file versus memory

- **Considered:** record a WAV file to temp storage, then read it.
- **Chosen:** `record`'s `startStream` with 16 kHz mono PCM16 into a `BytesBuilder`, converted to floats in memory and dropped after transcription.
- **Why:** a file, even a temporary one, is audio "kept" on disk, and a crash could leave it behind. Memory-only makes the privacy promise easy to keep. 30 s of audio is under 1 MB.

### 2.6 Getting the model onto the phone: bundle versus download

- **Considered:** bundling the model in the APK.
- **Chosen:** download on first use. Even the Fast model would double the APK, and the member should choose the size/accuracy trade-off. The download:
  - shows its size first and warns on mobile data;
  - keeps partial files (`deleteOnError: false`) and continues with an HTTP `Range` request;
  - checks the published SHA-256 before the file gets its final name, so a damaged or tampered file is never loaded;
  - is deleted if loading fails anyway, so the next try fetches a good copy.
- **Risk noted:** if the server ignored `Range`, the appended file would fail the checksum and be deleted, so a retry starts clean.

### 2.7 The permission package broke the Android build

- **First:** `permission_handler` 13.x.
- **Problem:** its Android part (14.x) uses Gradle Kotlin features (`kotlin { compilerOptions { … } }`) that this project's Android Gradle setup doesn't support, so the Gradle build failed.
- **Change:** pinned `permission_handler: ^12.0.1` (Android part 13.0.1). Revisit when the Android Gradle plugin is upgraded (milestone 16).
- We still use `permission_handler` rather than `record.hasPermission()`, because we need to tell "denied" from "denied for good" so we can offer Settings.

### 2.8 Speed: 50 seconds per clip, then 2

- **First benchmark** (debug test build): tiny took **~50 s per clip** whatever the clip's length, which is unusable.
- **Cause:** `-DCMAKE_BUILD_TYPE=Release` passed from Gradle did not reach debug variants. Their CMake cache said `debug`, and ggml compiled without optimisation (only our tiny bridge had `-O3`). The release APK was fine.
- **Change:** `add_compile_options(-O3)` and `NDEBUG` for every build type in our `CMakeLists.txt`. After that, tiny took ~2 s and base ~4 s.
- **Why per clip and not per second:** whisper always encodes a 30 s window, so a 3 s command costs about the same as an 11 s one. A later speed-up is to shrink `audio_ctx` for short clips.

### 2.9 Accuracy: synthetic test voices, Urdu script and the prompt

- **Test audio:** we had no real recordings yet, so we used the Windows `en-IN` voices (Heera, Ravi), reading 6 Hinglish commands in Latin script, plus whisper's 11 s English sample. That's good enough for speed and memory, but only a rough guide to accuracy: an English voice reading Roman Hindi isn't how members talk.
- **Problem 1: Hindi came back in Urdu script.** With `language = hi` and no prompt, the base model often answered in Arabic script, because whisper mixes up Hindi and Urdu.
- **Problem 2: Hinglish became English-sounding guesses** ("Today's dish is called…").
- **Change:** an `initial_prompt` per language, using generic trade phrases that don't repeat the test sentences:
  - Hindi: a Devanagari sentence, which steers the output to Devanagari.
  - English: a Roman Hinglish sentence, which steers toward Roman Hinglish spellings.
- **Effect:** base word error rate in English mode fell from 0.82 to 0.57; small reached 0.38. Hindi mode on the English voices stays poor, which we expected and which can't be judged from these clips.
- **Still open:** measuring with 30–50 real recordings from target users, and adding the business's own customer and product names to the prompt.

### 2.10 Runaway decoding

- **Problem:** in Hindi mode some clips took 12–34 s, because whisper repeated itself until the 30 s window filled.
- **Change:** `single_segment = true` and `max_tokens = 96`. A command is one short sentence. The worst case dropped to ~18 s, and Cancel is always available.

### 2.11 A crash on half a character

- **Problem:** the small model in Hindi mode crashed the benchmark with `FormatException: Missing extension byte`. Whisper splits text into pieces that can cut a multi-byte Devanagari character in two, so the joined bytes weren't valid UTF-8, and `toDartString()` threw.
- **Change:** `decodeSpeechText` decodes with `allowMalformed: true`, drops the replacement characters and tidies spaces. Real Hindi users would have hit this; a test now covers it.

### 2.12 The version said "-dev"

- **Problem:** `whisper_version()` returned `1.9.6-dev`, because whisper.cpp marks builds as dev by default. That string would have gone into every command's `asrVersion`.
- **Change:** `WHISPER_BUILD_IS_DEV=OFF`.

### 2.13 Measuring on the phone

- **Approach:** an integration test, `integration_test/speech_benchmark_test.dart`, runs the real engine and real model downloads on the phone. It prints a `BENCH` JSON line per clip and a `BENCH_SUMMARY` per model and language.
- **Problem:** pushing clips into the dev app's external folder, then running the test, failed. Installing a changed test APK **wiped the app's folder**, clips included.
- **Change:** the test waits up to 5 minutes for a `bench/ready` file. A small script pushes the clips once the test app is running, then touches `ready`.
- **Also learned:** the dev flavor talks to a local server (`config/dev.json`). Live-API checks need the prod flavor.

### 2.14 "The download stopped" after every finished download

- **Problem:** on the phone the model downloaded fully, then the app said "The download stopped. Try again." every time. The benchmark never showed it.
- **Cause:** the checksum ran in `Isolate.run(() => …)` inside `SpeechModelStore.download`. Dart closures in one function share a captured scope, so the isolate was also sent the download's `onProgress` callback, which holds the screen's `State` and can't be sent ("object is unsendable"). The benchmark passes no progress callback, so it passed. The panel then reported the error as a stopped download.
- **Change:** every `Isolate.run` now lives in a small top-level function that takes only strings and numbers: `_sha256Of`, `_initInIsolate` and `_transcribeInIsolate`. A test downloads with a progress callback holding an unsendable object.
- **For people who hit it:** the full file was kept as `.part`, so the next try skips the download and only runs the check.

### 2.15 Done and Discard did nothing after recording

- **Problem:** on the phone, the timer stopped when Done was tapped, but the panel stayed on "Listening" and nothing was written down. Discard did nothing either. The log showed `PlatformException(record, Recorder has not yet been created or has already been disposed.)`.
- **Cause:** `audioCaptureProvider` was a `Provider.autoDispose` that disposed the recorder in `onDispose`, and the panel only ever `ref.read` it. With nobody watching, Riverpod disposed it right after the read, so the native recorder was freed while recording. Stop then threw outside any `try`, which left the panel stuck. The widget tests used a fake that ignored `dispose`, so they passed.
- **Change:**
  - The provider now hands out a factory (`AudioCapture Function()`). The panel creates its recorder on the first Speak and disposes it when the panel closes.
  - Done and Discard catch a failed stop and return to the start, with a message.
  - The test fake now refuses everything after `dispose`, like the real recorder, and a test checks that leaving the screen disposes it.

---

## Part 3. Open items and next options

| Item | Why it matters | Possible next step |
|---|---|---|
| Real Hindi and Hinglish recordings (30–50) | All accuracy numbers so far come from synthetic English voices | Record target users, run the benchmark, then pick the default model and language strategy |
| Two more target phones, battery | The plan asks for 2–3 phones; only one has been measured | Same benchmark; read battery from `dumpsys batterystats` around a run |
| Speed on short clips | Every clip pays for a 30 s window | Set `audio_ctx` from the clip length (may cost some accuracy, so measure) |
| Domain vocabulary | Customer and product names are the hardest words | Add the business's top names to the prompt (watch the prompt length) |
| Hindi mode versus Roman Hinglish | Unclear which the backend parses better | Ask the backend team; possibly always transcribe Roman Hinglish with `en` |
| `permission_handler` pinned to 12.x | Newest version needs a newer Android Gradle setup | Upgrade with the Android tooling in milestone 16 |
| Server-side speech as a fallback | For phones that can't run speech, or if accuracy stays low | Only with an explicit privacy decision, because it uploads audio |
