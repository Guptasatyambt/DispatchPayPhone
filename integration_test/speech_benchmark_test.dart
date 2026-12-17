// Measures on-phone speech on a real phone (milestone 15, step 5).
//
// 1. Put 16 kHz mono 16-bit WAV clips, each with a .txt of what was said,
//    in the app's external files folder:
//      adb push bench/. /sdcard/Android/data/com.dispatchpay.dev/files/bench/
//      adb shell touch /sdcard/Android/data/com.dispatchpay.dev/files/bench/ready
//    (pushing while the test waits is fine: it waits up to 5 minutes for `ready`).
// 2. Run (the phone needs internet the first time, to download models):
//      flutter test integration_test/speech_benchmark_test.dart -d <device> --flavor dev
//        --dart-define-from-file=config/dev.json --dart-define=BENCH_MODELS=tiny-q5_1,base-q5_1
// Each clip prints a `BENCH {...}` line; a summary per model and language follows.

import 'dart:convert';
import 'dart:io';
import 'dart:math' as math;

import 'package:dio/dio.dart';
import 'package:dispatchpay/features/speech/data/model_store.dart';
import 'package:dispatchpay/features/speech/data/pcm.dart';
import 'package:dispatchpay/features/speech/data/speech_model.dart';
import 'package:dispatchpay/features/speech/data/whisper_engine.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

const _models = String.fromEnvironment('BENCH_MODELS', defaultValue: 'base-q5_1');
const _languages = String.fromEnvironment('BENCH_LANGUAGES', defaultValue: 'en,hi');

/// Word error rate of [heard] against [said], ignoring case and punctuation.
double wordErrorRate(String said, String heard) {
  List<String> words(String s) =>
      s.toLowerCase().replaceAll(RegExp(r'[^\p{L}\p{N}\s]', unicode: true), ' ').split(RegExp(r'\s+'))
        ..removeWhere((w) => w.isEmpty);
  final a = words(said), b = words(heard);
  if (a.isEmpty) return b.isEmpty ? 0 : 1;
  var row = List<int>.generate(b.length + 1, (j) => j);
  for (var i = 1; i <= a.length; i++) {
    final next = [i, ...List.filled(b.length, 0)];
    for (var j = 1; j <= b.length; j++) {
      next[j] = [row[j] + 1, next[j - 1] + 1, row[j - 1] + (a[i - 1] == b[j - 1] ? 0 : 1)].reduce(math.min);
    }
    row = next;
  }
  return row[b.length] / a.length;
}

void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('speech benchmark', timeout: const Timeout(Duration(minutes: 60)), (tester) async {
    final engine = WhisperEngine();
    expect(engine.supported, isTrue, reason: 'speech library did not load on this phone');
    final external = await getExternalStorageDirectory();
    // Installing the test app can wipe its folder, so clips may be pushed
    // after it starts: wait (up to 5 minutes) for a `ready` file next to them.
    final bench = Directory('${external!.path}/bench');
    for (var i = 0; i < 300 && !File('${bench.path}/ready').existsSync(); i++) {
      await Future<void>.delayed(const Duration(seconds: 1));
    }
    final clips = bench.listSync().whereType<File>().where((f) => f.path.endsWith('.wav')).toList()
      ..sort((a, b) => a.path.compareTo(b.path));
    expect(clips, isNotEmpty, reason: 'no clips in ${bench.path}');
    // ignore: avoid_print
    print(
      'BENCH_INFO ${jsonEncode({'cpus': Platform.numberOfProcessors, 'engine': engine.version, 'clips': clips.length})}',
    );

    SharedPreferences.setMockInitialValues({});
    final dir = Directory('${(await getApplicationSupportDirectory()).path}/speech')..createSync(recursive: true);
    final store = SpeechModelStore(
      dio: Dio(BaseOptions(receiveTimeout: const Duration(minutes: 5))),
      directory: () async => dir,
      prefs: await SharedPreferences.getInstance(),
    );

    for (final id in _models.split(',')) {
      final model = speechModelById(id);
      final download = Stopwatch()..start();
      final file = await store.download(model);
      final rssBefore = ProcessInfo.currentRss;
      final load = Stopwatch()..start();
      await engine.load(file.path);
      load.stop();
      final rssLoaded = ProcessInfo.currentRss;
      for (final language in _languages.split(',')) {
        var audio = 0.0, spent = 0.0, errors = 0.0;
        for (final clip in clips) {
          final samples = decodeWav(clip.readAsBytesSync());
          final reference = File(clip.path.replaceAll('.wav', '.txt'));
          final said = reference.existsSync() ? reference.readAsStringSync().trim() : '';
          final watch = Stopwatch()..start();
          final heard = await engine.transcribe(samples, language: language);
          watch.stop();
          final seconds = samples.length / speechSampleRate;
          final wer = wordErrorRate(said, heard);
          audio += seconds;
          spent += watch.elapsedMilliseconds / 1000;
          errors += wer;
          // ignore: avoid_print
          print(
            'BENCH ${jsonEncode({'model': model.id, 'lang': language, 'clip': clip.uri.pathSegments.last, 'audioS': seconds.toStringAsFixed(1), 'ms': watch.elapsedMilliseconds, 'rtf': (watch.elapsedMilliseconds / 1000 / seconds).toStringAsFixed(2), 'wer': wer.toStringAsFixed(2), 'heard': heard})}',
          );
        }
        // ignore: avoid_print
        print(
          'BENCH_SUMMARY ${jsonEncode({'model': model.id, 'lang': language, 'downloadAndCheckS': (download.elapsedMilliseconds / 1000).toStringAsFixed(1), 'loadMs': load.elapsedMilliseconds, 'modelMemoryMB': ((rssLoaded - rssBefore) / 1e6).round(), 'peakMemoryMB': (ProcessInfo.maxRss / 1e6).round(), 'per10sClipS': (spent / audio * 10).toStringAsFixed(1), 'meanWer': (errors / clips.length).toStringAsFixed(2)})}',
        );
      }
      await engine.release();
    }
  });
}
