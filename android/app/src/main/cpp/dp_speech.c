// The app's bridge to whisper.cpp: load a model, transcribe 16 kHz mono
// audio, cancel a transcription from another thread, and free the model.
// Dart calls these through FFI (lib/features/speech/data/whisper_bindings.dart).
// Audio only ever passes through memory here; nothing is written to disk.

#include <android/log.h>
#include <dlfcn.h>
#include <libgen.h>
#include <stdbool.h>
#include <stdint.h>
#include <string.h>

#include "ggml-backend.h"
#include "whisper.h"

#define TAG "dp_speech"

#define DPS_EXPORT __attribute__((visibility("default"))) __attribute__((used))

enum {
    DPS_OK = 0,
    DPS_CANCELLED = 1,
    DPS_TRUNCATED = 2,
    DPS_FAILED = -1,
};

static bool backends_loaded = false;

static void log_to_android(enum ggml_log_level level, const char * text, void * user_data) {
    (void) user_data;
    if (level == GGML_LOG_LEVEL_ERROR) {
        __android_log_write(ANDROID_LOG_ERROR, TAG, text);
    } else if (level == GGML_LOG_LEVEL_WARN) {
        __android_log_write(ANDROID_LOG_WARN, TAG, text);
    }
}

// The CPU backend is built in several variants (plain ARMv8, dot product,
// FP16, ...). ggml picks the best one this phone's CPU supports, from the
// folder the app's native libraries were installed to (next to this file).
static void load_backends(void) {
    if (backends_loaded) return;
    whisper_log_set(log_to_android, NULL);
    Dl_info info;
    char dir[1024] = {0};
    if (dladdr((void *) &load_backends, &info) != 0 && info.dli_fname != NULL) {
        strncpy(dir, info.dli_fname, sizeof(dir) - 1);
        ggml_backend_load_all_from_path(dirname(dir));
    } else {
        ggml_backend_load_all();
    }
    backends_loaded = true;
}

// Number of compute devices found: 0 means no CPU variant could run here.
DPS_EXPORT int dps_device_count(void) {
    load_backends();
    return (int) ggml_backend_dev_count();
}

DPS_EXPORT const char * dps_version(void) {
    return whisper_version();
}

DPS_EXPORT const char * dps_system_info(void) {
    load_backends();
    return whisper_print_system_info();
}

// Returns NULL when the model cannot be read.
DPS_EXPORT void * dps_init(const char * model_path) {
    load_backends();
    struct whisper_context_params params = whisper_context_default_params();
    params.use_gpu = false;
    return whisper_init_from_file_with_params(model_path, params);
}

static bool should_abort(void * user_data) {
    return __atomic_load_n((volatile int32_t *) user_data, __ATOMIC_RELAXED) != 0;
}

static bool should_start_encoder(struct whisper_context * ctx, struct whisper_state * state, void * user_data) {
    (void) ctx;
    (void) state;
    return !should_abort(user_data);
}

// Whisper pads every clip to 30 s (1500 encoder frames, 50 a second) and
// encodes all of it. A command is a few seconds, so encode only the clip plus
// a margin: a window cut too close loses the last words or makes whisper
// repeat itself, hence the margin and the floor. 0 means the full 30 s.
#define DPS_FRAMES_PER_SECOND 50
#define DPS_FULL_AUDIO_CTX 1500
#define DPS_MIN_AUDIO_CTX 384
#define DPS_MARGIN_SECONDS 2

static int dps_audio_ctx(int n_samples) {
    const int seconds = (n_samples + WHISPER_SAMPLE_RATE - 1) / WHISPER_SAMPLE_RATE;
    int ctx = (seconds + DPS_MARGIN_SECONDS) * DPS_FRAMES_PER_SECOND;
    if (ctx < DPS_MIN_AUDIO_CTX) ctx = DPS_MIN_AUDIO_CTX;
    return ctx >= DPS_FULL_AUDIO_CTX ? 0 : ctx;
}

// Transcribes [samples] (16 kHz mono floats) in [language] ("hi", "en" or
// "auto") into [out]. [prompt] (may be NULL) is sample text in the expected
// script and vocabulary, which keeps Hindi in Devanagari (not Urdu script).
// Another thread may set *cancel to non-zero to stop.
DPS_EXPORT int dps_transcribe(void * ctx, const float * samples, int n_samples, const char * language,
                              const char * prompt, int threads, volatile int32_t * cancel, char * out,
                              int out_capacity) {
    if (ctx == NULL || out == NULL || out_capacity <= 0) return DPS_FAILED;
    out[0] = '\0';

    struct whisper_full_params params = whisper_full_default_params(WHISPER_SAMPLING_GREEDY);
    params.n_threads = threads;
    params.language = language;
    params.translate = false;
    params.no_context = true;
    params.no_timestamps = true;
    params.print_special = false;
    params.print_progress = false;
    params.print_realtime = false;
    params.print_timestamps = false;
    params.suppress_blank = true;
    params.initial_prompt = prompt;
    // A command is one short sentence; this stops the rare repeating loop
    // (which can take half a minute) instead of waiting it out.
    params.max_tokens = 96;
    params.single_segment = true;
    // No re-decoding at higher temperatures when a pass looks unsure: each
    // retry costs a whole decode, and the prompt already keeps output steady.
    params.temperature_inc = 0.0f;
    params.audio_ctx = dps_audio_ctx(n_samples);
    params.abort_callback = should_abort;
    params.abort_callback_user_data = (void *) cancel;
    params.encoder_begin_callback = should_start_encoder;
    params.encoder_begin_callback_user_data = (void *) cancel;

    const int result = whisper_full((struct whisper_context *) ctx, params, samples, n_samples);
    if (should_abort((void *) cancel)) return DPS_CANCELLED;
    if (result != 0) return DPS_FAILED;

    size_t used = 0;
    const int segments = whisper_full_n_segments((struct whisper_context *) ctx);
    for (int i = 0; i < segments; i++) {
        const char * text = whisper_full_get_segment_text((struct whisper_context *) ctx, i);
        const size_t len = strlen(text);
        if (used + len + 1 > (size_t) out_capacity) return DPS_TRUNCATED;
        memcpy(out + used, text, len);
        used += len;
        out[used] = '\0';
    }
    return DPS_OK;
}

DPS_EXPORT void dps_free(void * ctx) {
    if (ctx != NULL) whisper_free((struct whisper_context *) ctx);
}
