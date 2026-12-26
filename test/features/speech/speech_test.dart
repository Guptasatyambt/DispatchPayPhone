import 'dart:async';
import 'dart:io';
import 'dart:isolate';
import 'dart:typed_data';

import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/features/speech/data/audio_capture.dart';
import 'package:dispatchpay/features/speech/data/model_store.dart';
import 'package:dispatchpay/features/speech/data/pcm.dart';
import 'package:dispatchpay/features/speech/data/speech_model.dart';
import 'package:dispatchpay/features/speech/data/whisper_engine.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../support/app_harness.dart';
import '../voice/voice_test.dart' show FakeVoice;

class FakeEngine implements SpeechEngine {
  FakeEngine({this.supported = true});

  @override
  final bool supported;

  String? loadedPath;
  int releases = 0;
  String? language;
  Float32List? heard;
  String result = 'Sharma ji ko 10 carton Lux kal bhejna';

  /// Texts for successive transcriptions, before falling back to [result].
  final results = <String>[];

  /// Every transcription asked for: its audio and the text said before it.
  final calls = <({Float32List samples, String? previous})>[];

  /// When set, the next transcription throws it.
  Object? failNext;

  /// When set, transcription waits for it (to cancel or check what shows meanwhile).
  Completer<void>? hold;
  Completer<String>? _running;

  @override
  String get version => '1.9.6';

  @override
  bool get loaded => loadedPath != null;

  @override
  Future<void> load(String path) async => loadedPath = path;

  @override
  Future<String> transcribe(Float32List samples, {required String language, String? previous}) async {
    heard = samples;
    calls.add((samples: Float32List.fromList(samples), previous: previous));
    final result = results.isEmpty ? this.result : results.removeAt(0);
    if (failNext case final e?) {
      failNext = null;
      throw e;
    }
    this.language = language;
    final running = _running = Completer<String>();
    if (hold case final hold?) {
      unawaited(hold.future.then((_) => running.isCompleted ? null : running.complete(result)));
    } else {
      running.complete(result);
    }
    try {
      return await running.future;
    } finally {
      _running = null;
    }
  }

  @override
  void cancel() {
    if (_running case final r? when !r.isCompleted) r.completeError(const SpeechCancelled());
  }

  @override
  Future<void> release() async {
    releases++;
    loadedPath = null;
  }
}

/// Behaves like the real recorder: once disposed, it refuses everything.
class FakeCapture implements AudioCapture {
  bool disposed = false;
  int starts = 0;
  int discards = 0;
  Float32List samples = speech(3);
  final _limit = Completer<void>();

  @override
  Future<void> start() async {
    _alive();
    starts++;
  }

  void _alive() {
    if (disposed) throw StateError('Recorder has not yet been created or has already been disposed.');
  }

  @override
  Stream<double> get level => const Stream.empty();

  @override
  Future<void> get reachedLimit => _limit.future;

  void hitLimit() => _limit.complete();

  @override
  Float32List recorded() => samples;

  @override
  Future<Float32List> stop() async {
    _alive();
    return samples;
  }

  @override
  Future<void> discard() async {
    _alive();
    discards++;
  }

  @override
  Future<void> dispose() async => disposed = true;
}

/// [seconds] of steady sound loud enough to count as speech.
Float32List speech(double seconds) =>
    Float32List((seconds * speechSampleRate).round())..fillRange(0, (seconds * speechSampleRate).round(), 0.1);

/// Sound with silence over [from, to) seconds.
Float32List withPause(double seconds, double from, double to) =>
    speech(seconds)..fillRange((from * speechSampleRate).round(), (to * speechSampleRate).round(), 0);

class FakeMic extends MicPermission {
  FakeMic(this.access, {this.afterRequest = MicAccess.granted});

  MicAccess access;
  final MicAccess afterRequest;
  int requests = 0;
  int settings = 0;

  @override
  Future<MicAccess> status() async => access;

  @override
  Future<MicAccess> request() async {
    requests++;
    return access = afterRequest;
  }

  @override
  Future<void> openSettings() async => settings++;
}

class FakeStore extends SpeechModelStore {
  FakeStore(SharedPreferences prefs, {this.installedNow = true})
    : super(dio: Dio(), directory: () async => Directory.systemTemp, prefs: prefs);

  bool installedNow;
  Object? downloadError;
  final downloads = <String>[];
  final deletes = <String>[];

  @override
  Future<File?> installed(SpeechModel model) async => installedNow ? File('/models/${model.fileName}') : null;

  @override
  Future<Set<String>> installedIds() async => {if (installedNow) chosen.id};

  @override
  Future<File> download(SpeechModel model, {void Function(double)? onProgress, CancelToken? cancel}) async {
    downloads.add(model.id);
    onProgress?.call(0.5);
    if (downloadError case final e?) throw e;
    installedNow = true;
    return File('/models/${model.fileName}');
  }

  @override
  Future<void> delete(SpeechModel model) async {
    deletes.add(model.id);
    installedNow = false;
  }
}

class Speech {
  Speech(this.h, this.engine, this.capture, this.mic, this.store);

  final AppHarness h;
  final FakeEngine engine;
  final FakeCapture capture;
  final FakeMic mic;
  final FakeStore store;
}

Future<Speech> openSpeech(
  WidgetTester tester, {
  FakeEngine? engine,
  MicAccess mic = MicAccess.granted,
  MicAccess afterRequest = MicAccess.granted,
  bool installed = true,
  bool wifi = true,
}) async {
  SharedPreferences.setMockInitialValues({});
  final prefs = await SharedPreferences.getInstance();
  final fakes = (
    engine ?? FakeEngine(),
    FakeCapture(),
    FakeMic(mic, afterRequest: afterRequest),
    FakeStore(prefs, installedNow: installed),
  );
  final backend = FakeBackend(memberships: [membership('b1', 'Sharma Traders')])..onRequest = FakeVoice().handle;
  final h = await pumpApp(
    tester,
    session: harnessSession(),
    selected: 'b1',
    backend: backend,
    overrides: [
      speechEngineProvider.overrideWithValue(fakes.$1),
      audioCaptureProvider.overrideWithValue(() => fakes.$2),
      micPermissionProvider.overrideWithValue(fakes.$3),
      speechModelStoreProvider.overrideWithValue(fakes.$4),
      onUnmeteredNetworkProvider.overrideWithValue(() async => wifi),
    ],
  );
  h.container.read(routerProvider).go(AppFeature.voiceCommands.path);
  await tester.pumpAndSettle();
  return Speech(h, fakes.$1, fakes.$2, fakes.$3, fakes.$4);
}

String typed(WidgetTester tester) => tester.widget<TextField>(find.byType(TextField)).controller!.text;

void main() {
  testWidgets('asks for the microphone first, then what is said lands in the box and is sent as speech', (
    tester,
  ) async {
    final s = await openSpeech(tester, mic: MicAccess.denied);
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    expect(find.text('Use the microphone?'), findsOneWidget);
    expect(find.textContaining('The recording is not sent anywhere and is not kept.'), findsOneWidget);
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(s.mic.requests, 1);
    expect(s.capture.starts, 1);
    expect(s.engine.loadedPath, endsWith('ggml-base-q5_1.bin'));
    expect(find.textContaining('Listening…'), findsOneWidget);

    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(s.engine.language, 'en');
    expect(typed(tester), 'Sharma ji ko 10 carton Lux kal bhejna');
    expect(find.text('Speak'), findsOneWidget);

    await _tapSend(tester);
    await tester.pumpAndSettle();
    final submit = requestBody(s.h.backend.lastRequest('POST', '/v1/voice-commands'));
    expect(submit['transcript'], 'Sharma ji ko 10 carton Lux kal bhejna');
    expect(submit['asrVersion'], 'whisper.cpp-1.9.6/base-q5_1');
  });

  testWidgets('a downloaded model is loaded when the screen opens, before Speak', (tester) async {
    final s = await openSpeech(tester);
    expect(s.engine.loadedPath, endsWith('ggml-base-q5_1.bin'));
    expect(s.mic.requests, 0);
    expect(s.capture.starts, 0);
  });

  testWidgets('opening the screen never downloads a missing model', (tester) async {
    final s = await openSpeech(tester, installed: false);
    expect(s.engine.loadedPath, isNull);
    expect(s.store.downloads, isEmpty);
  });

  testWidgets('Hindi listens for Hindi; typing over the text keeps it marked as speech, clearing it does not', (
    tester,
  ) async {
    final s = await openSpeech(tester);
    await tester.tap(find.text('Hindi'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(s.engine.language, 'hi');

    await tester.enterText(find.byType(TextField), '');
    await tester.enterText(find.byType(TextField), 'Ramesh se 5000 cash mile');
    await _tapSend(tester);
    await tester.pumpAndSettle();
    expect(requestBody(s.h.backend.lastRequest('POST', '/v1/voice-commands'))['asrVersion'], 'keyboard');
  });

  testWidgets('the first time, the model is downloaded once after saying how big it is', (tester) async {
    final s = await openSpeech(tester, installed: false, wifi: false);
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    expect(find.text('Download speech once?'), findsOneWidget);
    expect(find.textContaining('60 MB'), findsOneWidget);
    expect(find.textContaining('You are on mobile data.'), findsOneWidget);
    await tester.tap(find.text('Download'));
    await tester.pumpAndSettle();
    expect(s.store.downloads, ['base-q5_1']);
    expect(s.capture.starts, 1);
  });

  testWidgets('a damaged download says so and records nothing; not now does nothing', (tester) async {
    final s = await openSpeech(tester, installed: false);
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    expect(find.textContaining('You are on mobile data.'), findsNothing);
    await tester.tap(find.text('Not now'));
    await tester.pumpAndSettle();
    expect(s.store.downloads, isEmpty);

    s.store.downloadError = const ModelChecksumMismatch();
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Download'));
    await tester.pumpAndSettle();
    expect(find.text('The download was damaged, so it was deleted. Try again.'), findsOneWidget);
    expect(s.capture.starts, 0);
  });

  testWidgets('a microphone turned off for good offers settings and records nothing', (tester) async {
    final s = await openSpeech(tester, mic: MicAccess.blocked);
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    expect(find.textContaining('The microphone is off for DispatchPay.'), findsOneWidget);
    await tester.tap(find.text('Open settings'));
    await tester.pumpAndSettle();
    expect(s.mic.settings, 1);
    expect(s.capture.starts, 0);
  });

  testWidgets('writing down can be cancelled, and a too-short or silent clip says so', (tester) async {
    final s = await openSpeech(tester, engine: FakeEngine()..hold = Completer<void>());
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pump();
    await tester.pump();
    expect(find.textContaining('Writing down what you said'), findsOneWidget);
    await tester.tap(find.text('Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Speak'), findsOneWidget);
    expect(typed(tester), isEmpty);

    s.engine.hold = null;
    s.capture.samples = Float32List(1000);
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.textContaining('That was too short.'), findsOneWidget);

    s.capture.samples = speech(2);
    s.engine.result = '[BLANK_AUDIO]';
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Nothing was heard.'), findsOneWidget);
    expect(typed(tester), isEmpty);
  });

  testWidgets('leaving the app while recording drops the recording', (tester) async {
    final s = await openSpeech(tester);
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.paused);
    await tester.pumpAndSettle();
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.hidden);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.inactive);
    tester.binding.handleAppLifecycleStateChanged(AppLifecycleState.resumed);
    await tester.pumpAndSettle();
    expect(s.capture.discards, greaterThanOrEqualTo(1));
    expect(find.textContaining('Recording stopped because you left the app.'), findsOneWidget);
    expect(typed(tester), isEmpty);
  });

  testWidgets('recording stops by itself at the time limit and is written down', (tester) async {
    final s = await openSpeech(tester);
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    s.capture.hitLimit();
    await tester.pumpAndSettle();
    expect(typed(tester), 'Sharma ji ko 10 carton Lux kal bhejna');
  });

  testWidgets('a phone that cannot run speech still types, and leaving frees the model', (tester) async {
    await openSpeech(tester, engine: FakeEngine(supported: false));
    expect(find.text('Speak'), findsNothing);
    expect(find.textContaining('Speaking isn\'t available on this phone.'), findsOneWidget);
    expect(find.text('Send'), findsOneWidget);

    final s = await openSpeech(tester);
    await tester.tap(find.text('Speak'));
    await tester.pumpAndSettle();
    s.h.container.read(routerProvider).go(AppFeature.home.path);
    await tester.pumpAndSettle();
    expect(s.engine.releases, greaterThanOrEqualTo(1));
    expect(s.capture.disposed, isTrue);
  });

  testWidgets('speech settings choose a model and delete a download', (tester) async {
    final s = await openSpeech(tester);
    await tester.tap(find.byTooltip('Speech settings'));
    await tester.pumpAndSettle();
    expect(find.text('Balanced'), findsOneWidget);
    expect(find.text('60 MB · Downloaded'), findsOneWidget);
    await tester.tap(find.byTooltip('Delete download'));
    await tester.pumpAndSettle();
    expect(s.store.deletes, ['base-q5_1']);
    expect(find.text('Deleted.'), findsOneWidget);

    await tester.tap(find.text('Most accurate'));
    await tester.pumpAndSettle();
    expect(s.store.chosen.id, 'small-q5_1');
  });

  group('model download', () {
    late Directory dir;
    late SharedPreferences prefs;
    final bytes = Uint8List.fromList(List.generate(1000, (i) => i % 251));
    final model = SpeechModel(
      id: 'test',
      fileName: 'ggml-test.bin',
      bytes: bytes.length,
      sha256: sha256.convert(bytes).toString(),
      accuracy: 1,
    );

    setUp(() async {
      dir = await Directory.systemTemp.createTemp('speech');
      SharedPreferences.setMockInitialValues({});
      prefs = await SharedPreferences.getInstance();
    });
    tearDown(() => dir.delete(recursive: true));

    SpeechModelStore store(Uint8List Function(RequestOptions) serve, List<RequestOptions> seen) => SpeechModelStore(
      dio: Dio()..httpClientAdapter = _BytesAdapter(serve, seen),
      directory: () async => dir,
      prefs: prefs,
    );

    test('continues a partial download and keeps the file only when its checksum matches', () async {
      File('${dir.path}/ggml-test.bin.part').writeAsBytesSync(bytes.sublist(0, 400));
      final seen = <RequestOptions>[];
      final s = store((_) => Uint8List.sublistView(bytes, 400), seen);
      final file = await s.download(model);
      expect(seen.single.headers['Range'], 'bytes=400-');
      expect(file.readAsBytesSync(), bytes);
      expect(await s.installed(model), isNotNull);
      expect(File('${dir.path}/ggml-test.bin.part').existsSync(), isFalse);
    });

    test('progress shown on a screen (not sendable to an isolate) does not break the check', () async {
      final screen = ReceivePort(); // stands in for the State the app's progress callback holds
      addTearDown(screen.close);
      final seen = <double>[];
      final s = store((_) => bytes, []);
      final file = await s.download(
        model,
        onProgress: (p) {
          screen.hashCode;
          seen.add(p);
        },
      );
      expect(file.readAsBytesSync(), bytes);
      expect(seen.last, 1.0);
    });

    test('a file that does not match its checksum is deleted, never installed', () async {
      final s = store((_) => Uint8List(1000), []);
      await expectLater(s.download(model), throwsA(isA<ModelChecksumMismatch>()));
      expect(await s.installed(model), isNull);
      expect(dir.listSync(), isEmpty);
    });
  });

  test('WAV files and PCM become samples in [-1, 1]', () {
    final pcm = Uint8List.fromList([0x00, 0x80, 0xFF, 0x7F, 0, 0]);
    expect(pcm16ToFloat(pcm), [-1.0, 32767 / 32768, 0.0]);
    final header = BytesBuilder()
      ..add('RIFF'.codeUnits)
      ..add([0, 0, 0, 0])
      ..add('WAVEfmt '.codeUnits)
      ..add([16, 0, 0, 0, 1, 0, 1, 0])
      ..add([0x80, 0x3E, 0, 0, 0, 0x7D, 0, 0, 2, 0, 16, 0])
      ..add('data'.codeUnits)
      ..add([6, 0, 0, 0])
      ..add(pcm);
    expect(decodeWav(header.toBytes()), hasLength(3));
    expect(whisperLanguage('hi-IN'), 'hi');
    // A Devanagari character cut in half by whisper is dropped, not fatal.
    expect(decodeSpeechText([0xE0, 0xA4, 0xA8, 0xE0, 0xA4, 0x20, 0x41]), 'न A');
    expect(speechModelById('nope').id, defaultSpeechModelId);
  });
}

class _BytesAdapter implements HttpClientAdapter {
  _BytesAdapter(this.serve, this.seen);

  final Uint8List Function(RequestOptions) serve;
  final List<RequestOptions> seen;

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    seen.add(options);
    final body = serve(options);
    return ResponseBody.fromBytes(
      body,
      200,
      headers: {
        Headers.contentLengthHeader: ['${body.length}'],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}

/// Taps Send, scrolling it into view first.
Future<void> _tapSend(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Send'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Send'));
}
