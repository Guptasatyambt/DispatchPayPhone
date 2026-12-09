import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m04_imports_client.dart';
import '../../../core/api/generated/models/create_import_request.dart';
import '../../../core/api/generated/models/created_import.dart';
import '../../../core/api/generated/models/error_report.dart';
import '../../../core/api/generated/models/import_view.dart';
import '../../../core/api/generated/models/upload.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/auth/session_controller.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/time/clock.dart';
import 'import_types.dart';

/// A CSV file the user picked.
class PickedCsv {
  const PickedCsv(this.name, this.bytes);

  final String name;
  final Uint8List bytes;
}

/// CSV imports (backend module M04): create, upload the file straight to
/// storage, validate, then commit. The backend does the work in the
/// background; the app polls the import for its status.
class ImportRepository {
  ImportRepository(this._api, this._storage);

  final M04ImportsClient _api;

  /// Talks to object storage, not the API: no auth or business headers.
  final Dio _storage;

  /// Rows fetched per page of the preview.
  static const rowPageSize = 50;

  Future<CreatedImport> create(ImportType type, PickedCsv file, CommandKey key) {
    final body = CreateImportRequest(fileName: file.name, sizeBytes: file.bytes.length, type: type.wire);
    return _api.importCreate(body: body, idempotencyKey: key.keyFor(body.toJson()));
  }

  /// Sends the file to the short-lived upload link, with exactly the headers
  /// the backend asked for.
  Future<void> upload(Upload upload, Uint8List bytes) async {
    await _storage.request<void>(
      upload.url!,
      data: Stream<List<int>>.value(bytes),
      options: Options(
        method: upload.method ?? 'PUT',
        headers: {...?upload.headers, Headers.contentLengthHeader: bytes.length},
        responseType: ResponseType.plain,
      ),
    );
  }

  Future<ImportView> validate(String id, CommandKey key) =>
      _api.importValidate(id: id, idempotencyKey: key.keyFor(['validate', id]));

  Future<ImportView> get(String id, {bool errorsOnly = false, int page = 0}) =>
      _api.importGet(id: id, errorsOnly: errorsOnly, page: page, size: rowPageSize);

  Future<ImportView> commit(String id, CommandKey key) =>
      _api.importCommit(id: id, idempotencyKey: key.keyFor(['commit', id]));

  /// A download link, valid for a few minutes, for a CSV of the rows with errors.
  Future<ErrorReport> errorReport(String id) => _api.importErrors(id: id);
}

/// Plain HTTP for uploads to object storage.
final storageDioProvider = Provider<Dio>((ref) {
  final dio = Dio(
    BaseOptions(
      connectTimeout: const Duration(seconds: 15),
      sendTimeout: const Duration(minutes: 2),
      receiveTimeout: const Duration(seconds: 30),
    ),
  );
  ref.onDispose(dio.close);
  return dio;
});

final importRepositoryProvider = Provider<ImportRepository>(
  (ref) => ImportRepository(ref.watch(apiProvider).m04Imports, ref.watch(storageDioProvider)),
);

/// Opens the system file picker for one CSV file; null if the user cancels.
final csvPickerProvider = Provider<Future<PickedCsv?> Function()>((ref) {
  return () async {
    final files = await FilePicker.pickFiles(type: FileType.custom, allowedExtensions: const ['csv']);
    if (files.isEmpty) return null;
    final file = files.first;
    return PickedCsv(file.name, await file.xFile.readAsBytes());
  };
});

/// Opens a link outside the app (the browser downloads the error report).
final linkOpenerProvider = Provider<Future<bool> Function(Uri)>(
  (ref) =>
      (uri) => launchUrl(uri, mode: LaunchMode.externalApplication),
);

/// An import the user started on this phone. The backend has no list of
/// imports, so the app remembers them to reopen later.
class ImportRecord {
  const ImportRecord({required this.id, required this.type, required this.fileName, required this.createdAt});

  factory ImportRecord.fromJson(Map<String, Object?> json) => ImportRecord(
    id: json['id']! as String,
    type: ImportType.fromWire(json['type'] as String?) ?? ImportType.products,
    fileName: json['fileName']! as String,
    createdAt: DateTime.parse(json['createdAt']! as String),
  );

  final String id;
  final ImportType type;
  final String fileName;
  final DateTime createdAt;

  Map<String, Object?> toJson() => {
    'id': id,
    'type': type.wire,
    'fileName': fileName,
    'createdAt': createdAt.toIso8601String(),
  };
}

/// Recent imports of the selected business by the signed-in user, newest
/// first. Kept per user and business, so nobody sees another tenant's.
class ImportHistory extends Notifier<List<ImportRecord>> {
  static const maxEntries = 20;

  static String prefKey(String userId, String businessId) => 'imports.recent.$userId.$businessId';

  String? _key;

  @override
  List<ImportRecord> build() {
    final userId = ref.watch(sessionControllerProvider.select((s) => s.session?.userId));
    final businessId = ref.watch(selectedBusinessProvider);
    _key = userId == null || businessId == null ? null : prefKey(userId, businessId);
    final stored = _key == null ? null : ref.read(sharedPreferencesProvider).getString(_key!);
    if (stored == null) return const [];
    try {
      return [
        for (final entry in jsonDecode(stored) as List<Object?>) ImportRecord.fromJson(entry! as Map<String, Object?>),
      ];
    } on Object {
      return const []; // unreadable: start afresh rather than fail the screen
    }
  }

  Future<void> add(CreatedImport created, ImportType type) async {
    final record = ImportRecord(
      id: created.id!,
      type: type,
      fileName: created.fileName ?? '',
      createdAt: created.createdAt ?? ref.read(clockProvider)(),
    );
    state = [record, ...state.where((r) => r.id != record.id)].take(maxEntries).toList();
    final key = _key;
    if (key != null) {
      await ref.read(sharedPreferencesProvider).setString(key, jsonEncode([for (final r in state) r.toJson()]));
    }
  }
}

final importHistoryProvider = NotifierProvider<ImportHistory, List<ImportRecord>>(ImportHistory.new);
