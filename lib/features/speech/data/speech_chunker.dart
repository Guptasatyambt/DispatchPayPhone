import 'dart:async';
import 'dart:math' as math;
import 'dart:typed_data';

import 'pcm.dart';
import 'whisper_engine.dart';

// Writing speech down while it is still being said: every few seconds the
// part said so far is cut off and written down, so when the member taps Done
// only the last few seconds are left to do.
//
// Cuts fall in a pause between words, so no word is split. Without a pause
// (fast, unbroken speech) the cut falls at the longest chunk, and the next
// chunk starts a little earlier, repeating the end of this one: a word cut
// there is whole in the next chunk, and the repeated words are dropped when
// the texts are joined.

const _second = speechSampleRate;

/// A chunk is cut at the first pause this far into it...
const chunkMinSamples = 4 * _second;

/// ...or here, when there was no pause.
const chunkMaxSamples = 6 * _second;

/// How much of a chunk cut without a pause the next one repeats.
const chunkOverlapSamples = _second ~/ 2;

/// A pause is 100 ms quieter than [_pauseRatio] of how loud the chunk was.
const _window = _second ~/ 10;
const _hop = _window ~/ 2;
const _pauseRatio = 0.25;

/// RMS below this (about -48 dBFS) is silence whatever the chunk.
const _silenceRms = 0.004;

/// whisper.cpp returns nothing for less than a second of audio.
const _whisperMinSamples = _second;

/// How often the recording is checked for a chunk to cut.
const chunkPollInterval = Duration(milliseconds: 250);

double _rms(Float32List s, int from, int to) {
  to = math.min(to, s.length);
  if (to <= from) return 0;
  var sum = 0.0;
  for (var i = from; i < to; i++) {
    sum += s[i] * s[i];
  }
  return math.sqrt(sum / (to - from));
}

/// Where a chunk starting at [start] ends: the middle of the first pause
/// between 4 and 6 seconds into it. Null when none is recorded (yet).
int? findPause(Float32List samples, int start) {
  final from = start + chunkMinSamples;
  final end = math.min(samples.length, start + chunkMaxSamples);
  if (end - from < _window) return null;
  final threshold = math.max(_silenceRms, _pauseRatio * _rms(samples, start, from));
  for (var i = from; i + _window <= end; i += _hop) {
    if (_rms(samples, i, i + _window) < threshold) return i + _window ~/ 2;
  }
  return null;
}

/// Whether anything louder than silence is in [from, to).
bool hasSound(Float32List samples, int from, int to) {
  to = math.min(to, samples.length);
  for (var i = from; i < to; i += _hop) {
    if (_rms(samples, i, i + _window) >= _silenceRms) return true;
  }
  return false;
}

/// Whisper writes things like "[BLANK_AUDIO]" or "(music)" for silence.
bool isSpeechNoise(String text) => RegExp(r'^[\[(].*[\])]$').hasMatch(text.trim());

/// What one chunk said; [overlapped] when it repeats the end of the one before.
typedef ChunkText = ({String text, bool overlapped});

/// The chunks as one text. Where a chunk repeats the end of the one before,
/// the repeated words (up to three) are kept once, each as the chunk that
/// heard it whole wrote it: the earlier one for a word the overlap starts
/// inside, the later one for the word the cut fell inside.
String joinChunks(List<ChunkText> chunks) {
  final words = <String>[];
  for (final (i, chunk) in chunks.indexed) {
    var text = chunk.text.trim();
    // A chunk ends where the member paused, not where the sentence did.
    if (i < chunks.length - 1) text = text.replaceFirst(RegExp(r'[.।,!?]+$'), '');
    final next = text.split(RegExp(r'\s+')).where((w) => w.isNotEmpty).toList();
    if (chunk.overlapped) {
      final k = _repeated(words, next);
      for (var j = 0; j < k; j++) {
        final before = words[words.length - k + j];
        if (_plain(before).length > _plain(next[j]).length) next[j] = before;
      }
      words.removeRange(words.length - k, words.length);
    }
    words.addAll(next);
  }
  return words.join(' ');
}

/// How many words at the end of [before] [after] starts with again.
int _repeated(List<String> before, List<String> after) {
  for (var k = math.min(3, math.min(before.length, after.length)); k > 0; k--) {
    final tail = before.sublist(before.length - k);
    var same = true;
    for (var i = 0; i < k && same; i++) {
      final a = _plain(tail[i]), b = _plain(after[i]);
      same =
          a.isNotEmpty &&
          b.isNotEmpty &&
          (a == b ||
              // The overlap may start inside the first repeated word...
              (i == 0 && b.length >= 2 && a.endsWith(b)) ||
              // ...and the cut fell inside the last one.
              (i == k - 1 && a.length >= 2 && b.startsWith(a)));
    }
    if (same) return k;
  }
  return 0;
}

String _plain(String word) => word.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{M}\p{N}]', unicode: true), '');

/// Writes down one recording in chunks while it is being made. Make one per
/// recording: [start] it when recording starts, then either [finish] it with
/// the whole recording or [cancel] it.
class SpeechChunker {
  SpeechChunker({required SpeechEngine engine, required Float32List Function() recorded, required String language})
    : _engine = engine,
      _recorded = recorded,
      _language = language;

  final SpeechEngine _engine;
  final Float32List Function() _recorded;
  final String _language;

  final _chunks = <ChunkText>[];

  /// Where the next chunk starts, and whether it repeats the end of the last.
  int _start = 0;
  bool _overlapped = false;

  /// The chunk being written down in the background (never throws).
  Future<void>? _running;
  Timer? _timer;

  /// No more chunks are cut in the background.
  bool _stopped = false;
  bool _cancelled = false;

  void start() => _timer = Timer.periodic(chunkPollInterval, (_) => poll());

  /// Done once no chunk is being written down any more.
  Future<void> get idle => _running ?? Future<void>.value();

  /// Starts writing down the next chunk when one is ready and none is under way.
  void poll() {
    if (_running != null || _stopped) return;
    final samples = _recorded();
    if (samples.length < _start + chunkMinSamples) return;
    final from = _start, overlapped = _overlapped;
    final int end;
    if (findPause(samples, from) case final pause?) {
      end = pause;
      _start = pause;
      _overlapped = false;
    } else if (samples.length >= from + chunkMaxSamples) {
      end = from + chunkMaxSamples;
      _start = end - chunkOverlapSamples;
      _overlapped = true;
    } else {
      return;
    }
    _running = _write(samples, from, end, overlapped)
        .catchError((Object e) {
          if (e is SpeechCancelled) {
            _cancelled = true;
          } else {
            // Write this part down with the rest at the end instead.
            _start = from;
            _overlapped = overlapped;
            _stopped = true;
          }
        })
        .whenComplete(() => _running = null);
  }

  /// Writes down what is left of [recording] (all of it, as stopped) and
  /// returns the whole text. Throws [SpeechCancelled] after [cancel].
  Future<String> finish(Float32List recording) async {
    _timer?.cancel();
    _stopped = true;
    await idle;
    if (_cancelled) throw const SpeechCancelled();
    if (recording.length > _start) await _write(recording, _start, recording.length, _overlapped);
    if (_cancelled) throw const SpeechCancelled();
    return joinChunks(_chunks);
  }

  /// Stops at once: a chunk being written down is abandoned.
  void cancel() {
    _timer?.cancel();
    _stopped = true;
    _cancelled = true;
    _engine.cancel();
  }

  Future<void> _write(Float32List samples, int from, int to, bool overlapped) async {
    // Silence makes whisper invent text (often the sample prompt itself).
    if (!hasSound(samples, from, to)) return;
    final count = to - from;
    final audio = count >= _whisperMinSamples
        ? Float32List.sublistView(samples, from, to)
        : (Float32List(_whisperMinSamples)..setRange(0, count, samples, from));
    final text = await _engine.transcribe(
      audio,
      language: _language,
      previous: _chunks.isEmpty ? null : _chunks.last.text,
    );
    if (text.isNotEmpty && !isSpeechNoise(text)) _chunks.add((text: text, overlapped: overlapped));
  }
}
