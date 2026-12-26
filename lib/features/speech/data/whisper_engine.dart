import 'dart:convert';
import 'dart:ffi';
import 'dart:io';
import 'dart:isolate';
import 'dart:math' as math;
import 'dart:typed_data';

import 'package:ffi/ffi.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'speech_model.dart';

/// Thrown by [SpeechEngine.transcribe] when [SpeechEngine.cancel] stopped it.
class SpeechCancelled implements Exception {
  const SpeechCancelled();
}

/// Turns speech into text on the phone. Only one transcription runs at a time.
abstract class SpeechEngine {
  /// Whether this phone can run speech at all (64-bit ARM with the library).
  bool get supported;

  /// The whisper.cpp version, for the ASR version sent with commands.
  String get version;

  /// Loads the model at [path], unless it is already loaded. Throws when the
  /// file cannot be read as a model.
  Future<void> load(String path);

  bool get loaded;

  /// Text for [samples] (16 kHz mono) in [language] (`hi` or `en`).
  /// [previous] is what was said just before (the last chunk of the same
  /// recording): it carries names and spellings across the cut.
  Future<String> transcribe(Float32List samples, {required String language, String? previous});

  /// Stops a running transcription, which then throws [SpeechCancelled].
  void cancel();

  /// Frees the model's memory (it is loaded again when next needed).
  Future<void> release();
}

final speechEngineProvider = Provider<SpeechEngine>((ref) {
  final engine = WhisperEngine();
  ref.onDispose(engine.release);
  return engine;
});

typedef _InitC = Pointer<Void> Function(Pointer<Utf8>);
typedef _FreeC = Void Function(Pointer<Void>);
typedef _FreeDart = void Function(Pointer<Void>);
typedef _StringC = Pointer<Utf8> Function();
typedef _CountC = Int32 Function();
typedef _CountDart = int Function();
typedef _TranscribeC =
    Int32 Function(
      Pointer<Void>,
      Pointer<Float>,
      Int32,
      Pointer<Utf8>,
      Pointer<Utf8>,
      Int32,
      Pointer<Int32>,
      Pointer<Utf8>,
      Int32,
    );
typedef _TranscribeDart =
    int Function(
      Pointer<Void>,
      Pointer<Float>,
      int,
      Pointer<Utf8>,
      Pointer<Utf8>,
      int,
      Pointer<Int32>,
      Pointer<Utf8>,
      int,
    );

/// The functions of android/app/src/main/cpp/dp_speech.c.
class _Native {
  _Native(DynamicLibrary lib)
    : init = lib.lookupFunction<_InitC, _InitC>('dps_init'),
      free = lib.lookupFunction<_FreeC, _FreeDart>('dps_free'),
      version = lib.lookupFunction<_StringC, _StringC>('dps_version'),
      deviceCount = lib.lookupFunction<_CountC, _CountDart>('dps_device_count'),
      transcribe = lib.lookupFunction<_TranscribeC, _TranscribeDart>('dps_transcribe');

  static _Native open() => _Native(DynamicLibrary.open('libdp_speech.so'));

  final Pointer<Void> Function(Pointer<Utf8>) init;
  final _FreeDart free;
  final Pointer<Utf8> Function() version;
  final _CountDart deviceCount;
  final _TranscribeDart transcribe;
}

const _ok = 0;
const _cancelled = 1;
const _truncated = 2;

/// Room for the text of a 30-second clip, many times over.
const _outCapacity = 16 * 1024;

/// whisper.cpp through FFI. The heavy calls run on a short-lived isolate so
/// the screen keeps moving; the model stays in native memory between them,
/// passed across by address.
class WhisperEngine implements SpeechEngine {
  WhisperEngine();

  _Native? _native;
  bool? _supported;
  int _context = 0;
  String? _path;
  Future<void>? _running;

  /// Shared with the native side: non-zero asks a transcription to stop.
  Pointer<Int32>? _cancelFlag;

  _Native? get _lib {
    if (_supported == false) return null;
    try {
      return _native ??= _Native.open();
    } on Object {
      _supported = false;
      return null;
    }
  }

  @override
  bool get supported => _supported ??= Platform.isAndroid && _lib != null && _lib!.deviceCount() > 0;

  @override
  String get version => _lib?.version().toDartString() ?? 'unknown';

  @override
  bool get loaded => _context != 0;

  /// Loads and releases run one after another: the screen preloads the model
  /// when it opens, and Speak (or closing the screen) may come before that
  /// load is done. Run together, two loads would both keep a model in memory,
  /// and a release could miss a model that arrives just after it.
  Future<void> _queue = Future<void>.value();

  Future<void> _serial(Future<void> Function() step) {
    final done = _queue.then((_) => step());
    _queue = done.catchError((Object _) {});
    return done;
  }

  @override
  Future<void> load(String path) => _serial(() async {
    if (_context != 0 && _path == path) return;
    await _free();
    final address = await _initInIsolate(path);
    if (address == 0) throw StateError('Could not read the speech model');
    _context = address;
    _path = path;
  });

  /// Uses the big cores without starving the screen: whisper gains little past four.
  int get _threads => math.max(1, math.min(4, Platform.numberOfProcessors - 2));

  @override
  Future<String> transcribe(Float32List samples, {required String language, String? previous}) async {
    if (_context == 0) throw StateError('No speech model loaded');
    if (_running != null) throw StateError('Already transcribing');
    final cancel = _cancelFlag = calloc<Int32>();
    final audio = malloc<Float>(math.max(1, samples.length));
    audio.asTypedList(samples.length).setAll(0, samples);
    final lang = language.toNativeUtf8();
    final prompt = [whisperPrompt(language), ?previous].join(' ').toNativeUtf8();
    final out = malloc<Uint8>(_outCapacity).cast<Utf8>();
    final context = _context, threads = _threads, count = samples.length;
    final (cancelAt, audioAt, langAt, promptAt, outAt) = (
      cancel.address,
      audio.address,
      lang.address,
      prompt.address,
      out.address,
    );
    final job = _transcribeInIsolate(context, audioAt, count, langAt, promptAt, threads, cancelAt, outAt);
    _running = job;
    try {
      final result = await job;
      if (result == _cancelled) throw const SpeechCancelled();
      if (result != _ok && result != _truncated) throw StateError('Speech could not be read ($result)');
      return decodeSpeechText(out.cast<Uint8>().asTypedList(out.length));
    } finally {
      _running = null;
      _cancelFlag = null;
      calloc.free(cancel);
      malloc
        ..free(audio)
        ..free(lang)
        ..free(prompt)
        ..free(out);
    }
  }

  @override
  void cancel() => _cancelFlag?.value = 1;

  @override
  Future<void> release() => _serial(_free);

  Future<void> _free() async {
    if (_running case final running?) {
      cancel();
      await running.catchError((_) {});
    }
    if (_context != 0) {
      _lib?.free(Pointer.fromAddress(_context));
      _context = 0;
      _path = null;
    }
  }
}

/// Whisper can split a character (often Devanagari) between two pieces of
/// text, leaving bytes that are not valid UTF-8: keep the rest of the text.
String decodeSpeechText(List<int> bytes) =>
    utf8.decode(bytes, allowMalformed: true).replaceAll('\uFFFD', '').replaceAll(RegExp(r'\s+'), ' ').trim();

// The isolate calls live outside the class on purpose: a closure sends its
// whole scope to the new isolate, and a scope holding a callback or the
// engine itself cannot be sent. These take only numbers and strings.

Future<int> _initInIsolate(String path) => Isolate.run(() {
  final p = path.toNativeUtf8();
  try {
    return _Native.open().init(p).address;
  } finally {
    malloc.free(p);
  }
});

Future<int> _transcribeInIsolate(
  int context,
  int audio,
  int count,
  int language,
  int prompt,
  int threads,
  int cancel,
  int out,
) => Isolate.run(
  () => _Native.open().transcribe(
    Pointer.fromAddress(context),
    Pointer.fromAddress(audio),
    count,
    Pointer.fromAddress(language),
    Pointer.fromAddress(prompt),
    threads,
    Pointer.fromAddress(cancel),
    Pointer.fromAddress(out),
    _outCapacity,
  ),
);
