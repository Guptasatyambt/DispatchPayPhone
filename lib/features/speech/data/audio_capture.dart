import 'dart:async';
import 'dart:typed_data';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:record/record.dart';

import 'pcm.dart';

/// Records from the microphone into memory only: audio is never written to
/// a file, and is dropped as soon as it has been turned into text.
abstract class AudioCapture {
  /// Starts recording. Stops by itself after [maxSpeechDuration].
  Future<void> start();

  /// Loudness from 0 (silent) to 1 while recording, for the level meter.
  Stream<double> get level;

  /// Fires when recording stopped by itself at the time limit.
  Future<void> get reachedLimit;

  /// What has been recorded so far (16 kHz mono floats), while recording.
  Float32List recorded();

  /// Stops and returns what was recorded (16 kHz mono floats).
  Future<Float32List> stop();

  /// Stops and throws the audio away.
  Future<void> discard();

  Future<void> dispose();
}

/// Makes a recorder. The screen that records owns it and disposes it when it
/// closes (a provider that disposed it itself did so as soon as nothing
/// watched it, killing the recorder in the middle of a recording).
final audioCaptureProvider = Provider<AudioCapture Function()>((ref) => RecordAudioCapture.new);

class RecordAudioCapture implements AudioCapture {
  final _recorder = AudioRecorder();
  final _bytes = BytesBuilder(copy: false);
  StreamSubscription<Uint8List>? _audio;
  Timer? _limit;
  Completer<void> _reachedLimit = Completer<void>();

  @override
  Future<void> start() async {
    _bytes.clear();
    _reachedLimit = Completer<void>();
    final stream = await _recorder.startStream(
      const RecordConfig(
        encoder: AudioEncoder.pcm16bits,
        sampleRate: speechSampleRate,
        numChannels: 1,
        autoGain: true,
        noiseSuppress: true,
      ),
    );
    _audio = stream.listen(_bytes.add);
    _limit = Timer(maxSpeechDuration, () {
      if (!_reachedLimit.isCompleted) _reachedLimit.complete();
    });
  }

  @override
  Stream<double> get level => _recorder
      .onAmplitudeChanged(const Duration(milliseconds: 100))
      .map((a) => ((a.current + 50) / 50).clamp(0.0, 1.0)); // -50 dBFS and below reads as silence

  @override
  Future<void> get reachedLimit => _reachedLimit.future;

  Future<void> _end() async {
    _limit?.cancel();
    await _recorder.stop();
    await _audio?.cancel();
    _audio = null;
  }

  @override
  Float32List recorded() => pcm16ToFloat(_bytes.toBytes());

  @override
  Future<Float32List> stop() async {
    await _end();
    final samples = pcm16ToFloat(_bytes.takeBytes());
    // Whisper reads at most 30 seconds; drop anything past that.
    const max = speechSampleRate * 30;
    return samples.length > max ? Float32List.sublistView(samples, 0, max) : samples;
  }

  @override
  Future<void> discard() async {
    await _end();
    _bytes.clear();
  }

  @override
  Future<void> dispose() async {
    try {
      await discard();
    } on Object {
      // Not recording: nothing to stop.
    }
    await _recorder.dispose();
  }
}

enum MicAccess { granted, denied, blocked }

/// Asking for the microphone, and opening settings when it was refused for good.
class MicPermission {
  const MicPermission();

  static MicAccess _of(PermissionStatus s) => switch (s) {
    PermissionStatus.granted || PermissionStatus.limited => MicAccess.granted,
    PermissionStatus.permanentlyDenied || PermissionStatus.restricted => MicAccess.blocked,
    _ => MicAccess.denied,
  };

  Future<MicAccess> status() async => _of(await Permission.microphone.status);

  Future<MicAccess> request() async => _of(await Permission.microphone.request());

  Future<void> openSettings() => openAppSettings();
}

final micPermissionProvider = Provider<MicPermission>((ref) => const MicPermission());
