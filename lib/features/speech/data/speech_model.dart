/// A whisper.cpp model the phone can download once and keep for speech.
/// Checksums and sizes are those published with the files, so a broken or
/// tampered download is never loaded.
class SpeechModel {
  const SpeechModel({
    required this.id,
    required this.fileName,
    required this.bytes,
    required this.sha256,
    required this.accuracy,
  });

  /// Stable id kept in preferences, also part of the ASR version sent with commands.
  final String id;
  final String fileName;
  final int bytes;

  /// Lower-case hex SHA-256 of the whole file.
  final String sha256;

  /// 1 (rough, fastest) to 3 (best, slowest): how the choice is described.
  final int accuracy;

  Uri get url => Uri.parse('https://huggingface.co/ggerganov/whisper.cpp/resolve/main/$fileName');

  /// What a command made from this model's transcript says it came from.
  String asrVersion(String engineVersion) => 'whisper.cpp-$engineVersion/$id';
}

const speechModels = <SpeechModel>[
  SpeechModel(
    id: 'tiny-q5_1',
    fileName: 'ggml-tiny-q5_1.bin',
    bytes: 32152673,
    sha256: '818710568da3ca15689e31a743197b520007872ff9576237bda97bd1b469c3d7',
    accuracy: 1,
  ),
  SpeechModel(
    id: 'base-q5_1',
    fileName: 'ggml-base-q5_1.bin',
    bytes: 59707625,
    sha256: '422f1ae452ade6f30a004d7e5c6a43195e4433bc370bf23fac9cc591f01a8898',
    accuracy: 2,
  ),
  SpeechModel(
    id: 'small-q5_1',
    fileName: 'ggml-small-q5_1.bin',
    bytes: 190085487,
    sha256: 'ae85e4a935d7a567bd102fe55afc16bb595bdb618e11b2fc7591bc08120411bb',
    accuracy: 3,
  ),
];

/// Used until the member picks another one.
const defaultSpeechModelId = 'base-q5_1';

SpeechModel speechModelById(String? id) => speechModels.firstWhere(
  (m) => m.id == id,
  orElse: () => speechModels.firstWhere((m) => m.id == defaultSpeechModelId),
);

/// The whisper language for a voice command locale (hi-IN → hi).
String whisperLanguage(String locale) => locale.split('-').first.toLowerCase();

/// Sample text given to whisper before the audio: it follows the script and
/// words it sees. Without it, Hindi often comes back in Urdu script, and
/// Hinglish as English-sounding guesses. Generic trade phrases only.
String whisperPrompt(String language) => switch (language) {
  'hi' => 'सुरेश जी को पाँच डिब्बे भेजो। मोहन से दो हज़ार नकद मिले। नया ऑर्डर बनाओ।', // l10n-ignore
  _ => 'Suresh ji ko paanch dibbe bhejo. Mohan se do hazaar cash mile. Naya order banao.', // l10n-ignore
};
