import 'dart:typed_data';

/// The sample rate whisper.cpp expects, and the one the microphone records at.
const speechSampleRate = 16000;

/// The longest clip whisper reads in one go; recording stops by itself here.
const maxSpeechDuration = Duration(seconds: 30);

/// Converts little-endian signed 16-bit PCM to floats in [-1, 1].
Float32List pcm16ToFloat(Uint8List bytes) {
  final data = ByteData.sublistView(bytes);
  final count = bytes.length ~/ 2;
  final out = Float32List(count);
  for (var i = 0; i < count; i++) {
    out[i] = data.getInt16(i * 2, Endian.little) / 32768.0;
  }
  return out;
}

/// Reads a 16 kHz mono 16-bit PCM WAV file (used to measure speed on phones).
Float32List decodeWav(Uint8List bytes) {
  final data = ByteData.sublistView(bytes);
  if (bytes.length < 12 ||
      String.fromCharCodes(bytes, 0, 4) != 'RIFF' ||
      String.fromCharCodes(bytes, 8, 12) != 'WAVE') {
    throw const FormatException('Not a WAV file');
  }
  var offset = 12;
  int? channels, rate, bits;
  while (offset + 8 <= bytes.length) {
    final id = String.fromCharCodes(bytes, offset, offset + 4);
    final size = data.getUint32(offset + 4, Endian.little);
    final body = offset + 8;
    if (id == 'fmt ') {
      channels = data.getUint16(body + 2, Endian.little);
      rate = data.getUint32(body + 4, Endian.little);
      bits = data.getUint16(body + 14, Endian.little);
    } else if (id == 'data') {
      if (channels != 1 || rate != speechSampleRate || bits != 16) {
        throw FormatException('Need 16 kHz mono 16-bit audio, got $rate Hz, $channels channels, $bits bits');
      }
      final end = (body + size).clamp(body, bytes.length);
      return pcm16ToFloat(Uint8List.sublistView(bytes, body, end));
    }
    offset = body + size + (size.isOdd ? 1 : 0);
  }
  throw const FormatException('WAV file has no audio');
}
