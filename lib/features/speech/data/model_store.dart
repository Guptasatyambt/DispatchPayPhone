import 'dart:io';
import 'dart:isolate';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:crypto/crypto.dart';
import 'package:dio/dio.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../../../core/l10n/l10n.dart';
import 'speech_model.dart';

/// The downloaded file did not match its published checksum; it was deleted.
class ModelChecksumMismatch implements Exception {
  const ModelChecksumMismatch();
}

/// Where models live: app-private storage, not backed up, kept across updates.
final speechModelDirProvider = FutureProvider<Directory>((ref) async {
  final base = await getApplicationSupportDirectory();
  return Directory('${base.path}/speech').create(recursive: true);
});

/// A plain client for model files: none of the API's headers or tokens.
final speechDownloadDioProvider = Provider<Dio>(
  (ref) => Dio(BaseOptions(connectTimeout: const Duration(seconds: 20), receiveTimeout: const Duration(seconds: 60))),
);

/// Whether the phone is on Wi-Fi (or Ethernet) now, to warn before a big download on mobile data.
final onUnmeteredNetworkProvider = Provider<Future<bool> Function()>(
  (ref) => () async {
    final kinds = await Connectivity().checkConnectivity();
    return kinds.contains(ConnectivityResult.wifi) || kinds.contains(ConnectivityResult.ethernet);
  },
);

final speechModelStoreProvider = Provider<SpeechModelStore>(
  (ref) => SpeechModelStore(
    dio: ref.watch(speechDownloadDioProvider),
    directory: () => ref.read(speechModelDirProvider.future),
    prefs: ref.watch(sharedPreferencesProvider),
  ),
);

/// Downloads, checks and deletes speech models, and remembers which one the
/// member chose.
class SpeechModelStore {
  SpeechModelStore({required this.dio, required this.directory, required this.prefs});

  static const chosenKey = 'speech.model';

  final Dio dio;
  final Future<Directory> Function() directory;
  final SharedPreferences prefs;

  SpeechModel get chosen => speechModelById(prefs.getString(chosenKey));

  Future<void> choose(SpeechModel model) => prefs.setString(chosenKey, model.id);

  Future<File> _file(SpeechModel model) async => File('${(await directory()).path}/${model.fileName}');

  Future<File> _part(SpeechModel model) async => File('${(await _file(model)).path}.part');

  /// The model's file when it is fully downloaded and checked, else null.
  Future<File?> installed(SpeechModel model) async {
    final file = await _file(model);
    // Only a checked file is ever renamed to its final name; the size check
    // catches a file damaged afterwards without reading it all again.
    return file.existsSync() && file.lengthSync() == model.bytes ? file : null;
  }

  Future<Set<String>> installedIds() async => {
    for (final m in speechModels)
      if (await installed(m) != null) m.id,
  };

  /// Downloads [model], continuing an earlier partial download, then checks
  /// its SHA-256 before it can be used. [onProgress] gets 0..1.
  Future<File> download(SpeechModel model, {void Function(double)? onProgress, CancelToken? cancel}) async {
    if (await installed(model) case final file?) return file;
    final part = await _part(model);
    var have = part.existsSync() ? part.lengthSync() : 0;
    if (have > model.bytes) {
      await part.delete();
      have = 0;
    }
    if (have < model.bytes) {
      await dio.downloadUri(
        model.url,
        part.path,
        cancelToken: cancel,
        deleteOnError: false, // keep what arrived, to continue from there
        fileAccessMode: have > 0 ? FileAccessMode.append : FileAccessMode.write,
        options: Options(headers: {if (have > 0) 'Range': 'bytes=$have-'}),
        onReceiveProgress: (received, _) => onProgress?.call(((have + received) / model.bytes).clamp(0, 1)),
      );
    }
    final digest = await _sha256Of(part.path);
    if (digest != model.sha256) {
      await part.delete();
      throw const ModelChecksumMismatch();
    }
    return part.rename((await _file(model)).path);
  }

  Future<void> delete(SpeechModel model) async {
    for (final file in [await _file(model), await _part(model)]) {
      if (file.existsSync()) await file.delete();
    }
  }
}

/// SHA-256 of a file, read on another isolate. Kept apart from [SpeechModelStore.download]:
/// a closure there would share its scope, so the isolate would be sent the
/// download's progress callback too, which holds the screen and cannot be sent.
Future<String> _sha256Of(String path) =>
    Isolate.run(() async => (await sha256.bind(File(path).openRead()).first).toString());
