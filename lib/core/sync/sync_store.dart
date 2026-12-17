import 'dart:convert';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:uuid/uuid.dart';

import '../auth/session_controller.dart';
import '../db/app_database.dart';
import '../tenancy/selected_business.dart';
import '../time/clock.dart';

/// The kinds of record offline sync keeps on the phone (`type` in the feed).
abstract final class SyncType {
  static const godown = 'GODOWN';
  static const product = 'PRODUCT';
  static const customer = 'CUSTOMER';
  static const order = 'ORDER';
  static const dispatch = 'DISPATCH';
  static const returned = 'RETURN';
}

/// The actions that can be done offline and sent later (`type` of a command).
abstract final class SyncCommandType {
  static const orderDraftCreate = 'ORDER_DRAFT_CREATE';
  static const orderDraftUpdate = 'ORDER_DRAFT_UPDATE';
  static const dispatchDraftCreate = 'DISPATCH_DRAFT_CREATE';
  static const dispatchConfirm = 'DISPATCH_CONFIRM';
  static const stockInward = 'STOCK_INWARD';
  static const returnRecord = 'RETURN_RECORD';
  static const returnInspect = 'RETURN_INSPECT';
  static const voiceCommandSubmit = 'VOICE_COMMAND_SUBMIT';
}

/// Where a queued command stands.
abstract final class QueuedStatus {
  static const pending = 'PENDING';
  static const rejected = 'REJECTED';
  static const conflict = 'CONFLICT';

  static bool failed(String status) => status == rejected || status == conflict;
}

/// The signed-in user and selected business, or null without either.
final tenantScopeProvider = Provider<TenantScope?>((ref) {
  final userId = ref.watch(sessionControllerProvider.select((s) => s.session?.userId));
  final businessId = ref.watch(selectedBusinessProvider);
  return userId == null || businessId == null ? null : TenantScope(userId: userId, businessId: businessId);
});

/// A generated model's `toJson()` as plain JSON, nested models included.
Map<String, Object?>? jsonOf(Map<String, Object?>? json) =>
    json == null ? null : (jsonDecode(jsonEncode(json)) as Map).cast<String, Object?>();

/// A new id for a record or command made on this phone.
String newClientId() => const Uuid().v4();

/// The records and queued actions of one user and business on this phone.
class OfflineStore {
  OfflineStore(this._db, this.scope, this._clock);

  final AppDatabase _db;
  final TenantScope scope;
  final Clock _clock;

  static Map<String, Object?> _decode(String json) => (jsonDecode(json) as Map).cast<String, Object?>();

  /// The record as the user should see it: with their unsent changes.
  static Map<String, Object?>? current(CachedRecord row) {
    final json = row.localJson ?? row.serverJson;
    return json == null ? null : _decode(json);
  }

  /// Whether a complete copy was downloaded at least once: before that, the
  /// phone's records are no answer to "what is there".
  Future<bool> hasCopy() async => (await _db.syncCursor(scope))?.changesCursor != null;

  /// Every [type] record on the phone, with unsent changes.
  Future<List<Map<String, Object?>>> all(String type) async => [
    for (final row in await _db.records(scope, type)) ?current(row),
  ];

  Future<Map<String, Object?>?> one(String type, String id) async {
    final row = await _db.record(scope, type, id);
    return row == null ? null : current(row);
  }

  /// The server's own copy, without unsent changes.
  Future<Map<String, Object?>?> serverCopy(String type, String id) async {
    final json = (await _db.record(scope, type, id))?.serverJson;
    return json == null ? null : _decode(json);
  }

  DateTime now() => _clock();

  Future<void> putLocal(String type, String id, Map<String, Object?> json) =>
      _db.putLocalRecord(scope, type, id, jsonEncode(json), _clock());

  /// Ids of the records an unsent (or refused) action is about.
  Future<Set<String>> pendingIds() async => {for (final c in await _db.queuedCommands(scope)) ?c.targetId};

  Future<List<QueuedCommand>> commands() => _db.queuedCommands(scope);

  /// Queues an action done offline. [target] is the record it creates or
  /// changes, whose local copy [local] shows the action until it is sent.
  Future<String> queue({
    required String type,
    required Map<String, Object?> payload,
    int? expectedVersion,
    (String, String)? target,
    Map<String, Object?>? local,
    String label = '',
  }) async {
    final id = 'c-${newClientId()}';
    await _db.transaction(() async {
      await _db.enqueueCommand(
        scope,
        clientCommandId: id,
        type: type,
        payloadJson: jsonEncode(payload),
        expectedVersion: expectedVersion,
        occurredAt: _clock().toUtc(),
        targetType: target?.$1,
        targetId: target?.$2,
        label: label,
      );
      if (target != null && local != null) await putLocal(target.$1, target.$2, local);
    });
    return id;
  }
}

/// The store of the selected business, or null when nobody is signed in.
final offlineStoreProvider = Provider<OfflineStore?>((ref) {
  final scope = ref.watch(tenantScopeProvider);
  return scope == null ? null : OfflineStore(ref.watch(appDatabaseProvider), scope, ref.watch(clockProvider));
});
