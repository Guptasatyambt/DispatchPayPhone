import 'dart:async';
import 'dart:typed_data';

import 'package:dispatchpay/features/speech/data/pcm.dart';
import 'package:dispatchpay/features/speech/data/speech_chunker.dart';
import 'package:dispatchpay/features/speech/data/whisper_engine.dart';
import 'package:flutter_test/flutter_test.dart';

import 'speech_test.dart' show FakeEngine, speech, withPause;

double seconds(int samples) => samples / speechSampleRate;

SpeechChunker chunker(FakeEngine engine, Float32List audio) =>
    SpeechChunker(engine: engine, recorded: () => audio, language: 'hi');

void main() {
  group('finding a pause', () {
    test('cuts in the first pause between 4 and 6 seconds', () {
      final cut = findPause(withPause(8, 4.5, 4.7), 0)!;
      expect(seconds(cut), inInclusiveRange(4.5, 4.7));
      // Counted from where the chunk starts.
      expect(seconds(findPause(withPause(12, 8.2, 8.4), 3 * speechSampleRate)!), inInclusiveRange(8.2, 8.4));
    });

    test('a pause before 4 seconds or after 6 is not used, and unbroken speech has none', () {
      expect(findPause(withPause(8, 2, 2.5), 0), isNull);
      expect(findPause(withPause(8, 6.5, 7), 0), isNull);
      expect(findPause(speech(8), 0), isNull);
      expect(findPause(speech(4.05), 0), isNull, reason: 'not yet 100 ms past 4 s');
    });

    test('silence is never heard as speech', () {
      expect(hasSound(Float32List(speechSampleRate), 0, speechSampleRate), isFalse);
      expect(hasSound(withPause(2, 0, 1.9), 0, 2 * speechSampleRate), isTrue);
    });
  });

  group('joining chunks', () {
    test('chunks cut at a pause join with one space, without the full stop whisper adds', () {
      expect(
        joinChunks([
          (text: 'Suresh ji ko.', overlapped: false),
          (text: 'paanch dibbe bhejo.', overlapped: false),
        ]),
        'Suresh ji ko paanch dibbe bhejo.',
      );
    });

    test('words repeated by an overlap are kept once, the whole one winning', () {
      // The cut fell inside "paanch": the later chunk heard it whole.
      expect(
        joinChunks([
          (text: 'Suresh ji ko paa', overlapped: false),
          (text: 'ko paanch dibbe', overlapped: true),
        ]),
        'Suresh ji ko paanch dibbe',
      );
      // The overlap started inside "hazaar": the earlier chunk heard it whole.
      expect(
        joinChunks([
          (text: 'Mohan se do hazaar', overlapped: false),
          (text: 'zaar nakad mile', overlapped: true),
        ]),
        'Mohan se do hazaar nakad mile',
      );
      expect(
        joinChunks([
          (text: 'सुरेश जी को पाँ', overlapped: false),
          (text: 'को पाँच डिब्बे', overlapped: true),
        ]),
        'सुरेश जी को पाँच डिब्बे',
      );
    });

    test('an overlap that repeated nothing joins as it is', () {
      expect(
        joinChunks([
          (text: 'naya order', overlapped: false),
          (text: 'banao', overlapped: true),
        ]),
        'naya order banao',
      );
    });
  });

  group('writing down while speaking', () {
    test('cuts at a pause while recording, and leaves only the rest for Done', () async {
      final audio = withPause(9, 4.5, 4.7);
      final engine = FakeEngine()..results.addAll(['Suresh ji ko.', 'paanch dibbe bhejo']);
      final chunks = chunker(engine, audio);

      chunks.poll();
      await chunks.idle;
      expect(engine.calls, hasLength(1));
      expect(seconds(engine.calls[0].samples.length), inInclusiveRange(4.5, 4.7));
      expect(engine.calls[0].previous, isNull);

      expect(await chunks.finish(audio), 'Suresh ji ko paanch dibbe bhejo');
      expect(engine.calls, hasLength(2));
      expect(seconds(engine.calls[1].samples.length), inInclusiveRange(4.3, 4.5));
      expect(engine.calls[1].previous, 'Suresh ji ko.');
    });

    test('without a pause, cuts at 6 seconds and the next chunk repeats half a second', () async {
      final audio = speech(10);
      final engine = FakeEngine()..results.addAll(['Suresh ji ko paa', 'ko paanch dibbe']);
      final chunks = chunker(engine, audio);
      chunks.poll();
      await chunks.idle;
      expect(seconds(engine.calls[0].samples.length), 6);
      expect(await chunks.finish(audio), 'Suresh ji ko paanch dibbe');
      expect(seconds(engine.calls[1].samples.length), 4.5);
    });

    test('nothing is cut before 4 seconds, or while a chunk is being written down', () async {
      final engine = FakeEngine();
      var audio = speech(3.9);
      final chunks = SpeechChunker(engine: engine, recorded: () => audio, language: 'hi');
      chunks.poll();
      expect(engine.calls, isEmpty);

      audio = speech(14);
      chunks
        ..poll()
        ..poll();
      expect(engine.calls, hasLength(1));
      await chunks.idle;
      chunks.poll();
      expect(engine.calls, hasLength(2));
      await chunks.idle;
    });

    test('a short command is written down once, as before', () async {
      final engine = FakeEngine();
      final audio = speech(3);
      final chunks = chunker(engine, audio)..poll();
      expect(await chunks.finish(audio), engine.result);
      expect(engine.calls.single.samples, hasLength(audio.length));
    });

    test('silence after the last pause is not sent, a short last bit is padded to a second', () async {
      final silentEnd = withPause(6.5, 4.5, 6.5);
      var engine = FakeEngine()..results.add('naya order');
      var chunks = chunker(engine, silentEnd)..poll();
      expect(await chunks.finish(silentEnd), 'naya order');
      expect(engine.calls, hasLength(1));

      final shortEnd = withPause(5, 4.5, 4.6);
      engine = FakeEngine();
      chunks = chunker(engine, shortEnd)..poll();
      await chunks.finish(shortEnd);
      expect(engine.calls.last.samples, hasLength(speechSampleRate));
    });

    test('a chunk that fails is written down again with the rest at the end', () async {
      final audio = withPause(9, 4.5, 4.7);
      final engine = FakeEngine()..failNext = StateError('busy');
      final chunks = chunker(engine, audio)..poll();
      await chunks.idle;
      expect(await chunks.finish(audio), engine.result);
      expect(engine.calls.last.samples, hasLength(audio.length));
    });

    test('cancelling abandons the chunk under way and the rest', () async {
      final audio = withPause(9, 4.5, 4.7);
      final engine = FakeEngine()..hold = Completer<void>();
      final chunks = chunker(engine, audio)..poll();
      chunks.cancel();
      await expectLater(chunks.finish(audio), throwsA(isA<SpeechCancelled>()));
      expect(engine.calls, hasLength(1));
    });
  });
}
