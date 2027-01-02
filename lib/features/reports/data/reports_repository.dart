import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m13_reports_exports_reminders_client.dart';
import '../../../core/api/generated/models/aging.dart';
import '../../../core/api/generated/models/export_create_request.dart';
import '../../../core/api/generated/models/export_view.dart';
import '../../../core/api/generated/models/near_expiry.dart';
import '../../../core/api/generated/models/summary.dart';
import '../../../core/api/generated/models/unmatched.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/auth/session_controller.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart' show sharedPreferencesProvider;
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/time/clock.dart';

/// The reports, each as of the end of a business date: three on receivables
/// and one on stock batches that expired or soon will.
enum ReportKind {
  summary('SUMMARY'),
  aging('AGING'),
  unmatched('UNMATCHED'),
  nearExpiry('NEAR_EXPIRY');

  const ReportKind(this.wire);

  final String wire;

  static ReportKind? fromWire(String? wire) => values.where((k) => k.wire == wire).firstOrNull;
}

/// Export statuses: queued, then running, then ready (or failed); a ready
/// file is kept 7 days, then the export has expired.
abstract final class ExportStatus {
  static const queued = 'QUEUED';
  static const running = 'RUNNING';
  static const ready = 'READY';
  static const failed = 'FAILED';
  static const expired = 'EXPIRED';

  /// Still being built: worth checking again.
  static bool isWorking(String? status) => status == queued || status == running;
}

/// Receivables reports and their CSV exports (backend module M13). Reports
/// need `REPORT_READ`; exports also need `EXPORT_CREATE` and are built in the
/// background as the member who asked. Without a date, a report is as of
/// today in the business's time zone.
class ReportsRepository {
  ReportsRepository(this._api);

  final M13ReportsExportsRemindersClient _api;

  Future<Summary> summary(LocalDate? asOf) => _api.reportSummary(asOf: asOf?.toWire());

  Future<Aging> aging(LocalDate? asOf) => _api.reportAging(asOf: asOf?.toWire());

  Future<Unmatched> unmatched(LocalDate? asOf) => _api.reportUnmatched(asOf: asOf?.toWire());

  /// Batches with stock that expired by [asOf] or expire within [days] after
  /// it (the business's own window when null). Values need `PRODUCT_COST_READ`.
  Future<NearExpiry> nearExpiry(LocalDate? asOf, {int? days, String? godownId}) =>
      _api.reportNearExpiry(asOf: asOf?.toWire(), days: days, godownId: godownId);

  /// Queues a CSV export of [report] as of [asOf].
  Future<ExportView> createExport(ReportKind report, LocalDate? asOf, CommandKey key) {
    final body = ExportCreateRequest(report: report.wire, asOf: asOf?.toWire());
    return _api.reportCreateExport(body: body, idempotencyKey: key.keyFor(['export', body.toJson()]));
  }

  /// The export; while ready it carries a fresh download link valid for 5 minutes.
  Future<ExportView> export(String id) => _api.reportGetExport(id: id);
}

final reportsRepositoryProvider = Provider<ReportsRepository>(
  (ref) => ReportsRepository(ref.watch(apiProvider).m13ReportsExportsReminders),
);

final summaryReportProvider = FutureProvider.autoDispose.family<Summary, LocalDate?>((ref, asOf) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(reportsRepositoryProvider).summary(asOf);
}, retry: noAutomaticRetry);

final agingReportProvider = FutureProvider.autoDispose.family<Aging, LocalDate?>((ref, asOf) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(reportsRepositoryProvider).aging(asOf);
}, retry: noAutomaticRetry);

final unmatchedReportProvider = FutureProvider.autoDispose.family<Unmatched, LocalDate?>((ref, asOf) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(reportsRepositoryProvider).unmatched(asOf);
}, retry: noAutomaticRetry);

typedef NearExpiryQuery = ({LocalDate? asOf, int? days, String? godownId});

final nearExpiryReportProvider = FutureProvider.autoDispose.family<NearExpiry, NearExpiryQuery>((ref, query) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(reportsRepositoryProvider).nearExpiry(query.asOf, days: query.days, godownId: query.godownId);
}, retry: noAutomaticRetry);

/// An export the user asked for on this phone. The backend has no list of
/// exports, so the app remembers them to reopen later.
class ExportRecord {
  const ExportRecord({required this.id, required this.report, this.asOf, required this.createdAt});

  factory ExportRecord.fromJson(Map<String, Object?> json) => ExportRecord(
    id: json['id']! as String,
    report: ReportKind.fromWire(json['report'] as String?) ?? ReportKind.summary,
    asOf: LocalDate.tryParse(json['asOf'] as String?),
    createdAt: DateTime.parse(json['createdAt']! as String),
  );

  final String id;
  final ReportKind report;
  final LocalDate? asOf;
  final DateTime createdAt;

  Map<String, Object?> toJson() => {
    'id': id,
    'report': report.wire,
    'asOf': asOf?.toWire(),
    'createdAt': createdAt.toIso8601String(),
  };
}

/// Recent exports of the selected business by the signed-in user, newest
/// first. Kept per user and business, so nobody sees another tenant's.
class ExportHistory extends Notifier<List<ExportRecord>> {
  static const maxEntries = 20;

  static String prefKey(String userId, String businessId) => 'exports.recent.$userId.$businessId';

  String? _key;

  @override
  List<ExportRecord> build() {
    final userId = ref.watch(sessionControllerProvider.select((s) => s.session?.userId));
    final businessId = ref.watch(selectedBusinessProvider);
    _key = userId == null || businessId == null ? null : prefKey(userId, businessId);
    final stored = _key == null ? null : ref.read(sharedPreferencesProvider).getString(_key!);
    if (stored == null) return const [];
    try {
      return [
        for (final entry in jsonDecode(stored) as List<Object?>) ExportRecord.fromJson(entry! as Map<String, Object?>),
      ];
    } on Object {
      return const []; // unreadable: start afresh rather than fail the screen
    }
  }

  Future<void> add(ExportView created, ReportKind report) async {
    final record = ExportRecord(
      id: created.id!,
      report: ReportKind.fromWire(created.report?.json) ?? report,
      asOf: LocalDate.tryParse(created.asOf),
      createdAt: created.createdAt ?? ref.read(clockProvider)(),
    );
    state = [record, ...state.where((r) => r.id != record.id)].take(maxEntries).toList();
    final key = _key;
    if (key != null) {
      await ref.read(sharedPreferencesProvider).setString(key, jsonEncode([for (final r in state) r.toJson()]));
    }
  }
}

final exportHistoryProvider = NotifierProvider<ExportHistory, List<ExportRecord>>(ExportHistory.new);

/// One export as it is now.
final exportProvider = FutureProvider.autoDispose.family<ExportView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(reportsRepositoryProvider).export(id);
}, retry: noAutomaticRetry);
