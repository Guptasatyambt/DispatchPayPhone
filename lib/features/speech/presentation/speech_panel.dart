import 'dart:async';
import 'dart:io';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/ui/design.dart';
import '../../master_data/presentation/common.dart';
import '../data/audio_capture.dart';
import '../data/model_store.dart';
import '../data/pcm.dart';
import '../data/speech_chunker.dart';
import '../data/speech_model.dart';
import '../data/whisper_engine.dart';
import 'speech_models_screen.dart';

enum _Phase { idle, downloading, preparing, recording, transcribing }

/// Clips shorter than this are almost always a mis-tap.
const _minSamples = speechSampleRate ~/ 2;

/// The "Speak" button of the voice screen and what follows it: microphone
/// permission, a one-time model download, recording, and turning the
/// recording into text on the phone. The text goes to [onText] for the
/// member to check and edit; typing always stays possible.
class SpeechPanel extends ConsumerStatefulWidget {
  const SpeechPanel({super.key, required this.locale, required this.enabled, required this.onText});

  /// The voice command locale (hi-IN or en-IN): the language listened for.
  final String locale;
  final bool enabled;

  /// The recognised text and the ASR version that produced it.
  final void Function(String text, String asrVersion) onText;

  @override
  ConsumerState<SpeechPanel> createState() => _SpeechPanelState();
}

class _SpeechPanelState extends ConsumerState<SpeechPanel> with WidgetsBindingObserver {
  late final SpeechEngine _engine = ref.read(speechEngineProvider);

  /// Made on the first Speak (so just opening the screen never touches the
  /// microphone) and disposed with the panel.
  AudioCapture? _recorder;
  AudioCapture get _capture => _recorder ??= ref.read(audioCaptureProvider)();
  /// Writes down the recording in progress chunk by chunk while it is said.
  SpeechChunker? _chunks;
  _Phase _phase = _Phase.idle;
  String? _message;
  double _progress = 0;
  double _level = 0;
  int _seconds = 0;
  CancelToken? _download;
  StreamSubscription<double>? _levels;
  Timer? _clock;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    unawaited(_preload());
  }

  /// Loads an already downloaded model while the member is still reading the
  /// screen, so Speak starts recording at once. Never downloads, and stays
  /// quiet on failure: Speak loads again and reports a damaged model then.
  Future<void> _preload() async {
    if (!_engine.supported) return;
    try {
      final store = ref.read(speechModelStoreProvider);
      final file = await store.installed(store.chosen);
      if (file == null || !mounted) return;
      await _engine.load(file.path);
    } on Object {
      // Left to Speak.
    }
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    _download?.cancel();
    _stopMeters();
    _chunks?.cancel();
    if (_recorder case final recorder?) unawaited(recorder.dispose()); // also drops a recording in progress
    // Leaving voice commands frees the model's memory; it loads again next time.
    unawaited(_engine.release());
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (_phase == _Phase.recording && (state == AppLifecycleState.paused || state == AppLifecycleState.hidden)) {
      // A call or another app took over: drop the half-said command.
      _stopMeters();
      _chunks?.cancel();
      unawaited(_capture.discard());
      _set(_Phase.idle, message: context.l10n.speechStoppedInBackground);
    }
  }

  @override
  void didHaveMemoryPressure() {
    if (_phase == _Phase.idle) unawaited(_engine.release());
  }

  void _set(_Phase phase, {String? message}) {
    if (!mounted) return;
    setState(() {
      _phase = phase;
      _message = message;
    });
  }

  void _stopMeters() {
    _clock?.cancel();
    unawaited(_levels?.cancel());
    _levels = null;
  }

  Future<void> _speak() async {
    final l10n = context.l10n;
    setState(() => _message = null);
    if (!await _askForMicrophone()) return;
    final store = ref.read(speechModelStoreProvider);
    final model = store.chosen;
    var file = await store.installed(model);
    if (file == null) {
      if (!await _confirmDownload(model)) return;
      file = await _downloadModel(store, model);
      if (file == null) return;
    }
    _set(_Phase.preparing);
    try {
      await _engine.load(file.path);
    } on Object {
      // A damaged file: delete it so the next try downloads a good one.
      await store.delete(model);
      _set(_Phase.idle, message: l10n.speechFailed);
      return;
    }
    // A chunk of a recording just dropped may still be stopping.
    await _chunks?.idle;
    if (!mounted) return;
    try {
      await _capture.start();
    } on Object {
      _set(_Phase.idle, message: l10n.speechFailed);
      return;
    }
    _chunks = SpeechChunker(engine: _engine, recorded: _capture.recorded, language: whisperLanguage(widget.locale))
      ..start();
    _seconds = 0;
    _level = 0;
    _levels = _capture.level.listen((v) => mounted ? setState(() => _level = v) : null);
    _clock = Timer.periodic(const Duration(seconds: 1), (_) => mounted ? setState(() => _seconds++) : null);
    unawaited(_capture.reachedLimit.then((_) => _phase == _Phase.recording ? _finish() : null));
    _set(_Phase.recording);
  }

  Future<bool> _askForMicrophone() async {
    final l10n = context.l10n;
    final mic = ref.read(micPermissionProvider);
    var access = await mic.status();
    if (access == MicAccess.granted || !mounted) return access == MicAccess.granted;
    if (access == MicAccess.denied) {
      final go = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          icon: const Icon(Icons.mic_none),
          title: Text(l10n.speechMicTitle),
          content: Text(l10n.speechMicBody),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.speechNotNow)),
            FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.speechContinue)),
          ],
        ),
      );
      if (go != true) return false;
      access = await mic.request();
      if (access == MicAccess.granted) return true;
    }
    if (access == MicAccess.blocked && mounted) {
      final open = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(l10n.speechMicBlocked),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.speechNotNow)),
            FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.speechOpenSettings)),
          ],
        ),
      );
      if (open == true) await mic.openSettings();
    }
    return false;
  }

  Future<bool> _confirmDownload(SpeechModel model) async {
    final l10n = context.l10n;
    final unmetered = await ref.read(onUnmeteredNetworkProvider)();
    if (!mounted) return false;
    final go = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.download_outlined),
        title: Text(l10n.speechDownloadTitle),
        content: Text(
          [
            l10n.speechDownloadBody(l10n.speechMegabytes(megabytes(model.bytes))),
            if (!unmetered) l10n.speechMobileData,
          ].join('\n\n'),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.speechNotNow)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.speechDownload)),
        ],
      ),
    );
    return go == true;
  }

  Future<File?> _downloadModel(SpeechModelStore store, SpeechModel model) async {
    final l10n = context.l10n;
    final cancel = _download = CancelToken();
    setState(() {
      _phase = _Phase.downloading;
      _progress = 0;
      _message = null;
    });
    try {
      return await store.download(
        model,
        cancel: cancel,
        onProgress: (p) => mounted ? setState(() => _progress = p) : null,
      );
    } on ModelChecksumMismatch {
      _set(_Phase.idle, message: l10n.speechDamaged);
    } on DioException catch (e) {
      _set(_Phase.idle, message: CancelToken.isCancel(e) ? null : l10n.speechDownloadFailed);
    } on Object {
      _set(_Phase.idle, message: l10n.speechDownloadFailed);
    } finally {
      _download = null;
    }
    return null;
  }

  Future<void> _discard() async {
    _stopMeters();
    _chunks?.cancel();
    try {
      await _capture.discard();
    } on Object {
      // The recording is gone either way.
    }
    _set(_Phase.idle);
  }

  Future<void> _finish() async {
    final l10n = context.l10n;
    _stopMeters();
    final chunks = _chunks!;
    final Float32List samples;
    try {
      samples = await _capture.stop();
    } on Object {
      chunks.cancel();
      _set(_Phase.idle, message: l10n.speechFailed);
      return;
    }
    if (samples.length < _minSamples) {
      chunks.cancel();
      _set(_Phase.idle, message: l10n.speechTooShort);
      return;
    }
    _set(_Phase.transcribing);
    try {
      // Most of a long recording is already written down by now.
      final text = await chunks.finish(samples);
      if (!mounted) return;
      if (text.isEmpty) {
        _set(_Phase.idle, message: l10n.speechNothingHeard);
        return;
      }
      final model = ref.read(speechModelStoreProvider).chosen;
      widget.onText(text, model.asrVersion(_engine.version));
      _set(_Phase.idle);
    } on SpeechCancelled {
      _set(_Phase.idle);
    } on Object {
      _set(_Phase.idle, message: l10n.speechFailed);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    if (!_engine.supported) {
      return Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(l10n.speechUnsupported, style: theme.textTheme.bodySmall),
      );
    }
    final busy = _phase != _Phase.idle;
    return Padding(
      padding: const EdgeInsets.only(bottom: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          switch (_phase) {
            _Phase.idle => Row(
              children: [
                Expanded(
                  child: FilledButton.tonalIcon(
                    onPressed: widget.enabled ? _speak : null,
                    icon: const Icon(Icons.mic),
                    label: Text(l10n.speechSpeak),
                  ),
                ),
                IconButton(
                  tooltip: l10n.speechSettings,
                  onPressed: () => pushPage<void>(context, const SpeechModelsScreen()),
                  icon: const Icon(Icons.tune),
                ),
              ],
            ),
            _Phase.downloading => _Working(
              text: l10n.speechDownloading((_progress * 100).floor()),
              value: _progress,
              action: TextButton(onPressed: () => _download?.cancel(), child: Text(l10n.commonCancel)),
            ),
            _Phase.preparing => _Working(text: l10n.speechPreparing),
            _Phase.recording => _Working(
              icon: Icon(Icons.mic, color: theme.colorScheme.error),
              text: l10n.speechListening(_seconds),
              value: _level,
              action: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  TextButton(onPressed: _discard, child: Text(l10n.speechDiscard)),
                  const SizedBox(width: 8),
                  FilledButton.icon(onPressed: _finish, icon: const Icon(Icons.stop), label: Text(l10n.commonDone)),
                ],
              ),
            ),
            _Phase.transcribing => _Working(
              text: l10n.speechTranscribing,
              action: TextButton(onPressed: () => _chunks?.cancel(), child: Text(l10n.commonCancel)),
            ),
          },
          if (_message != null && !busy)
            Padding(
              padding: const EdgeInsets.only(top: 4),
              child: Text(_message!, style: TextStyle(color: theme.colorScheme.error)),
            ),
        ],
      ),
    );
  }
}

/// A step in progress: what is happening, a bar, and how to stop it.
class _Working extends StatelessWidget {
  const _Working({required this.text, this.value, this.action, this.icon});

  final String text;
  final double? value;
  final Widget? action;
  final Widget? icon;

  @override
  Widget build(BuildContext context) {
    return SurfacePanel(
      padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Row(
            children: [
              if (icon != null) ...[icon!, const SizedBox(width: 8)],
              Expanded(child: Text(text)),
            ],
          ),
          const SizedBox(height: 8),
          LinearProgressIndicator(value: value),
          if (action != null) Align(alignment: Alignment.centerRight, child: action),
        ],
      ),
    );
  }
}

/// Whole megabytes, as shown for downloads.
int megabytes(int bytes) => (bytes / 1000000).round();
