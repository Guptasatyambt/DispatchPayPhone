import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m02_audit_client.dart';
import '../../../core/api/generated/models/audit_event_view.dart';
import '../../../core/api/generated/models/worker_summary.dart';
import '../../../core/format/local_date.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';

/// Who did an audited action: a member, or the system acting for one.
const auditActorSystem = 'SYSTEM';

/// Where an audited change came from, as the backend names it.
abstract final class AuditSource {
  static const manual = 'MANUAL';
  static const voice = 'VOICE';
  static const import = 'IMPORT';
  static const sync = 'SYNC';
  static const system = 'SYSTEM';
}

/// The business's change history (backend module M02, `AUDIT_READ`):
/// newest first, optionally for one record, one kind of record or a period.
class AuditRepository {
  AuditRepository(this._api);

  final M02AuditClient _api;

  static const pageSize = 30;

  /// [from] and [to] are calendar days on the phone, both included.
  Future<PageChunk<AuditEventView>> events(
    String? next, {
    String? resourceType,
    String? resourceId,
    LocalDate? from,
    LocalDate? to,
    int size = pageSize,
  }) async {
    final page = int.parse(next ?? '0');
    final result = await _api.auditList(
      page: page,
      size: size,
      resourceType: resourceType,
      resourceId: resourceId,
      from: from == null ? null : startOfDay(from),
      // The backend's `to` is exclusive: the start of the next day.
      to: to == null ? null : startOfDay(to.addDays(1)),
    );
    return PageChunk.fromPage(
      result.items ?? const [],
      page: page,
      totalPages: result.totalPages ?? 0,
      total: result.totalElements,
    );
  }

  /// Midnight at the start of [day] on the phone, as a UTC instant.
  static String startOfDay(LocalDate day) => DateTime(day.year, day.month, day.day).toUtc().toIso8601String();
}

final auditRepositoryProvider = Provider<AuditRepository>((ref) => AuditRepository(ref.watch(apiProvider).m02Audit));

/// The latest changes to one record, for the activity section of its page.
final recordActivityProvider = FutureProvider.autoDispose.family<PageChunk<AuditEventView>, String>((ref, resourceId) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(auditRepositoryProvider).events(null, resourceId: resourceId, size: recordActivitySize);
}, retry: noAutomaticRetry);

/// How many changes a record's page shows before "See all".
const recordActivitySize = 5;

/// Email of each worker by membership id, to name who made a change. Only
/// the owner may list workers; for anyone else (or if it fails) it is empty
/// and changes by others read "a team member".
final memberNamesProvider = FutureProvider<Map<String, String>>((ref) async {
  final access = await ref.watch(businessAccessProvider.future);
  if (access == null || !access.isOwner) return const {};
  final api = ref.watch(apiProvider).m01IdentityAccess;
  final names = <String, String>{};
  try {
    for (var page = 0; page < 10; page++) {
      final result = await api.workerList(page: page, size: 100);
      for (final WorkerSummary w in result.items ?? const []) {
        if (w.membershipId != null && w.email != null) names[w.membershipId!] = w.email!;
      }
      if (page + 1 >= (result.totalPages ?? 0)) break;
    }
  } on Object {
    // Names are a convenience: the history still shows without them.
  }
  return names;
}, retry: noAutomaticRetry);
