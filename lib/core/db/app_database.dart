import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/session_controller.dart';

part 'app_database.g.dart';

/// Which signed-in user and business a local row belongs to. Every read and
/// write goes through one, so one tenant's records can never surface while
/// another business is selected (F03 gate).
class TenantScope {
  const TenantScope({required this.userId, required this.businessId});

  final String userId;
  final String businessId;

  @override
  bool operator ==(Object other) => other is TenantScope && other.userId == userId && other.businessId == businessId;

  @override
  int get hashCode => Object.hash(userId, businessId);
}

/// Unsent work: a form the user started, with the idempotency key it will be
/// (or was) sent with. Survives the app being killed. Never shown as
/// server-confirmed.
class Drafts extends Table {
  TextColumn get id => text()();
  TextColumn get userId => text()();
  TextColumn get businessId => text()();

  /// What the draft is for, e.g. `order.create`.
  TextColumn get kind => text()();
  TextColumn get payloadJson => text()();
  TextColumn get commandKeyJson => text().nullable()();
  DateTimeColumn get createdAt => dateTime()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Last server response for a screen, shown while refreshing. Read-only copy.
class CacheEntries extends Table {
  TextColumn get userId => text()();
  TextColumn get businessId => text()();
  TextColumn get cacheKey => text()();
  TextColumn get json => text()();
  DateTimeColumn get fetchedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {userId, businessId, cacheKey};
}

/// A record downloaded by offline sync (`serverJson`, as its own GET endpoint
/// returns it) and, while an offline action on it waits to be sent, the
/// app's local copy showing that action (`localJson`). Reads prefer the local
/// copy; the server copy keeps arriving underneath it.
@DataClassName('CachedRecord')
class SyncRecords extends Table {
  TextColumn get userId => text()();
  TextColumn get businessId => text()();

  /// `GODOWN`, `PRODUCT`, `CUSTOMER`, `ORDER`, `DISPATCH` or `RETURN`.
  TextColumn get type => text()();
  TextColumn get id => text()();
  TextColumn get serverJson => text().nullable()();
  TextColumn get localJson => text().nullable()();
  DateTimeColumn get updatedAt => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {userId, businessId, type, id};
}

/// Where downloading stands for one user and business: the change feed
/// cursor once a snapshot is complete, or the cursor of an unfinished one.
@DataClassName('SyncCursor')
class SyncStates extends Table {
  TextColumn get userId => text()();
  TextColumn get businessId => text()();
  TextColumn get changesCursor => text().nullable()();
  TextColumn get snapshotCursor => text().nullable()();
  DateTimeColumn get lastSyncedAt => dateTime().nullable()();

  /// The [AppDatabase.copyVersion] the copy was downloaded for.
  IntColumn get copyVersion => integer().withDefault(const Constant(1))();

  @override
  Set<Column<Object>> get primaryKey => {userId, businessId};
}

/// An action done offline, waiting to be sent with `POST /v1/sync/commands`
/// in the order it was done ([seq]). Stays `PENDING` until the server's
/// result arrives; a refused one keeps its error until the user deals with it.
@DataClassName('QueuedCommand')
class SyncCommandQueue extends Table {
  IntColumn get seq => integer().autoIncrement()();
  TextColumn get userId => text()();
  TextColumn get businessId => text()();
  TextColumn get clientCommandId => text().unique()();

  /// `ORDER_DRAFT_CREATE`, `DISPATCH_CONFIRM`, …
  TextColumn get type => text()();
  TextColumn get payloadJson => text()();
  IntColumn get expectedVersion => integer().nullable()();
  DateTimeColumn get occurredAt => dateTime()();

  /// The record the command creates or changes, when it is one the app caches.
  TextColumn get targetType => text().nullable()();
  TextColumn get targetId => text().nullable()();

  /// What the user sees for it while it waits, e.g. the customer's name.
  TextColumn get label => text().withDefault(const Constant(''))();

  /// `PENDING`, `REJECTED` or `CONFLICT` (accepted ones are removed).
  TextColumn get status => text()();
  TextColumn get errorCode => text().nullable()();
  TextColumn get errorMessage => text().nullable()();
}

@DriftDatabase(tables: [Drafts, CacheEntries, SyncRecords, SyncStates, SyncCommandQueue])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// The on-device database. Each flavor is a separate app, so dev, staging
  /// and prod never share this file.
  factory AppDatabase.open() => AppDatabase(driftDatabase(name: 'dispatchpay'));

  /// Raised when records gain fields the app needs offline: an older copy is
  /// downloaded afresh once, as the change feed never resends what did not
  /// change. 2: products say whether they track batches.
  static const copyVersion = 2;

  @override
  int get schemaVersion => 3;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(syncRecords);
        await m.createTable(syncStates);
        await m.createTable(syncCommandQueue);
      } else if (from < 3) {
        await m.addColumn(syncStates, syncStates.copyVersion);
      }
    },
  );

  // ---- drafts ----

  Future<List<Draft>> draftsOfKind(TenantScope scope, String kind) =>
      (select(drafts)
            ..where((d) => d.userId.equals(scope.userId) & d.businessId.equals(scope.businessId) & d.kind.equals(kind))
            ..orderBy([(d) => OrderingTerm.desc(d.updatedAt)]))
          .get();

  Future<Draft?> draft(TenantScope scope, String id) =>
      (select(drafts)
            ..where((d) => d.id.equals(id) & d.userId.equals(scope.userId) & d.businessId.equals(scope.businessId)))
          .getSingleOrNull();

  Future<void> saveDraft(
    TenantScope scope, {
    required String id,
    required String kind,
    required String payloadJson,
    String? commandKeyJson,
    required DateTime now,
  }) async {
    final existing = await draft(scope, id);
    await into(drafts).insertOnConflictUpdate(
      DraftsCompanion.insert(
        id: id,
        userId: scope.userId,
        businessId: scope.businessId,
        kind: kind,
        payloadJson: payloadJson,
        commandKeyJson: Value(commandKeyJson),
        createdAt: existing?.createdAt ?? now,
        updatedAt: now,
      ),
    );
  }

  Future<void> deleteDraft(TenantScope scope, String id) => (delete(
    drafts,
  )..where((d) => d.id.equals(id) & d.userId.equals(scope.userId) & d.businessId.equals(scope.businessId))).go();

  // ---- cache ----

  Future<CacheEntry?> cached(TenantScope scope, String key) =>
      (select(cacheEntries)..where(
            (c) => c.userId.equals(scope.userId) & c.businessId.equals(scope.businessId) & c.cacheKey.equals(key),
          ))
          .getSingleOrNull();

  Future<void> putCache(TenantScope scope, String key, String json, DateTime now) =>
      into(cacheEntries).insertOnConflictUpdate(
        CacheEntriesCompanion.insert(
          userId: scope.userId,
          businessId: scope.businessId,
          cacheKey: key,
          json: json,
          fetchedAt: now,
        ),
      );

  // ---- offline sync: records ----

  Future<List<CachedRecord>> records(TenantScope scope, String type) => (select(
    syncRecords,
  )..where((r) => r.userId.equals(scope.userId) & r.businessId.equals(scope.businessId) & r.type.equals(type))).get();

  Future<CachedRecord?> record(TenantScope scope, String type, String id) =>
      (select(syncRecords)..where(
            (r) =>
                r.userId.equals(scope.userId) &
                r.businessId.equals(scope.businessId) &
                r.type.equals(type) &
                r.id.equals(id),
          ))
          .getSingleOrNull();

  /// Stores the server's copy, keeping any local copy over it.
  Future<void> putServerRecord(TenantScope scope, String type, String id, String json, DateTime now) async {
    final existing = await record(scope, type, id);
    await into(syncRecords).insertOnConflictUpdate(
      SyncRecordsCompanion.insert(
        userId: scope.userId,
        businessId: scope.businessId,
        type: type,
        id: id,
        serverJson: Value(json),
        localJson: Value(existing?.localJson),
        updatedAt: now,
      ),
    );
  }

  /// Drops the server's copy (deleted, or out of the user's view). A local
  /// copy, still waiting to be sent, stays.
  Future<void> dropServerRecord(TenantScope scope, String type, String id, DateTime now) async {
    final existing = await record(scope, type, id);
    if (existing == null) return;
    if (existing.localJson == null) {
      await _recordRow(scope, type, id).go();
    } else {
      await (update(syncRecords)..where((r) => _isRow(r, scope, type, id))).write(
        SyncRecordsCompanion(serverJson: const Value(null), updatedAt: Value(now)),
      );
    }
  }

  /// Stores the app's local copy of a record changed offline.
  Future<void> putLocalRecord(TenantScope scope, String type, String id, String json, DateTime now) async {
    final existing = await record(scope, type, id);
    await into(syncRecords).insertOnConflictUpdate(
      SyncRecordsCompanion.insert(
        userId: scope.userId,
        businessId: scope.businessId,
        type: type,
        id: id,
        serverJson: Value(existing?.serverJson),
        localJson: Value(json),
        updatedAt: now,
      ),
    );
  }

  /// Drops the local copy: the action was sent, or the user gave it up.
  Future<void> dropLocalRecord(TenantScope scope, String type, String id, DateTime now) async {
    final existing = await record(scope, type, id);
    if (existing == null) return;
    if (existing.serverJson == null) {
      await _recordRow(scope, type, id).go();
    } else {
      await (update(syncRecords)..where((r) => _isRow(r, scope, type, id))).write(
        SyncRecordsCompanion(localJson: const Value(null), updatedAt: Value(now)),
      );
    }
  }

  Expression<bool> _isRow(SyncRecords r, TenantScope scope, String type, String id) =>
      r.userId.equals(scope.userId) & r.businessId.equals(scope.businessId) & r.type.equals(type) & r.id.equals(id);

  DeleteStatement<SyncRecords, CachedRecord> _recordRow(TenantScope scope, String type, String id) =>
      delete(syncRecords)..where((r) => _isRow(r, scope, type, id));

  /// Before a fresh snapshot: every server copy goes, and the cursors with
  /// them. Local copies of unsent actions stay.
  Future<void> resetServerRecords(TenantScope scope) => transaction(() async {
    await (delete(
      syncRecords,
    )..where((r) => r.userId.equals(scope.userId) & r.businessId.equals(scope.businessId) & r.localJson.isNull())).go();
    await (update(syncRecords)..where((r) => r.userId.equals(scope.userId) & r.businessId.equals(scope.businessId)))
        .write(const SyncRecordsCompanion(serverJson: Value(null)));
    await (delete(
      syncStates,
    )..where((s) => s.userId.equals(scope.userId) & s.businessId.equals(scope.businessId))).go();
  });

  // ---- offline sync: cursors ----

  Future<SyncCursor?> syncCursor(TenantScope scope) => (select(
    syncStates,
  )..where((s) => s.userId.equals(scope.userId) & s.businessId.equals(scope.businessId))).getSingleOrNull();

  Future<void> saveSyncCursor(
    TenantScope scope, {
    required String? changesCursor,
    required String? snapshotCursor,
    DateTime? lastSyncedAt,
  }) async {
    final existing = await syncCursor(scope);
    await into(syncStates).insertOnConflictUpdate(
      SyncStatesCompanion.insert(
        userId: scope.userId,
        businessId: scope.businessId,
        changesCursor: Value(changesCursor),
        snapshotCursor: Value(snapshotCursor),
        lastSyncedAt: Value(lastSyncedAt ?? existing?.lastSyncedAt),
        copyVersion: const Value(copyVersion),
      ),
    );
  }

  // ---- offline sync: command queue ----

  /// Every queued command, oldest first.
  Future<List<QueuedCommand>> queuedCommands(TenantScope scope) =>
      (select(syncCommandQueue)
            ..where((c) => c.userId.equals(scope.userId) & c.businessId.equals(scope.businessId))
            ..orderBy([(c) => OrderingTerm.asc(c.seq)]))
          .get();

  Future<void> enqueueCommand(
    TenantScope scope, {
    required String clientCommandId,
    required String type,
    required String payloadJson,
    int? expectedVersion,
    required DateTime occurredAt,
    String? targetType,
    String? targetId,
    String label = '',
  }) => into(syncCommandQueue).insert(
    SyncCommandQueueCompanion.insert(
      userId: scope.userId,
      businessId: scope.businessId,
      clientCommandId: clientCommandId,
      type: type,
      payloadJson: payloadJson,
      expectedVersion: Value(expectedVersion),
      occurredAt: occurredAt,
      targetType: Value(targetType),
      targetId: Value(targetId),
      label: Value(label),
      status: 'PENDING',
    ),
  );

  Future<void> markCommand(
    TenantScope scope,
    String clientCommandId, {
    required String status,
    String? errorCode,
    String? errorMessage,
  }) =>
      (update(syncCommandQueue)..where(
            (c) =>
                c.userId.equals(scope.userId) &
                c.businessId.equals(scope.businessId) &
                c.clientCommandId.equals(clientCommandId),
          ))
          .write(
            SyncCommandQueueCompanion(
              status: Value(status),
              errorCode: Value(errorCode),
              errorMessage: Value(errorMessage),
            ),
          );

  /// Gives a refused command a new id and queues it again (the server keeps
  /// nothing of a failed command, but a new id makes the retry explicit).
  Future<void> requeueCommand(
    TenantScope scope,
    String clientCommandId, {
    required String newClientCommandId,
    int? expectedVersion,
  }) =>
      (update(syncCommandQueue)..where(
            (c) =>
                c.userId.equals(scope.userId) &
                c.businessId.equals(scope.businessId) &
                c.clientCommandId.equals(clientCommandId),
          ))
          .write(
            SyncCommandQueueCompanion(
              clientCommandId: Value(newClientCommandId),
              expectedVersion: expectedVersion == null ? const Value.absent() : Value(expectedVersion),
              status: const Value('PENDING'),
              errorCode: const Value(null),
              errorMessage: const Value(null),
            ),
          );

  Future<void> removeCommand(TenantScope scope, String clientCommandId) =>
      (delete(syncCommandQueue)..where(
            (c) =>
                c.userId.equals(scope.userId) &
                c.businessId.equals(scope.businessId) &
                c.clientCommandId.equals(clientCommandId),
          ))
          .go();

  /// When the user loses access to a business (suspension, removal).
  Future<void> forgetBusiness(String userId, String businessId) => transaction(() async {
    await (delete(cacheEntries)..where((c) => c.userId.equals(userId) & c.businessId.equals(businessId))).go();
    await (delete(drafts)..where((d) => d.userId.equals(userId) & d.businessId.equals(businessId))).go();
    await (delete(syncRecords)..where((r) => r.userId.equals(userId) & r.businessId.equals(businessId))).go();
    await (delete(syncStates)..where((s) => s.userId.equals(userId) & s.businessId.equals(businessId))).go();
    await (delete(syncCommandQueue)..where((c) => c.userId.equals(userId) & c.businessId.equals(businessId))).go();
  });

  /// On sign-out and session expiry: nothing of the previous user stays.
  Future<void> wipe() => transaction(() async {
    await delete(cacheEntries).go();
    await delete(drafts).go();
    await delete(syncRecords).go();
    await delete(syncStates).go();
    await delete(syncCommandQueue).go();
  });
}

final appDatabaseProvider = Provider<AppDatabase>((ref) {
  final db = AppDatabase.open();
  ref.onDispose(db.close);
  return db;
});

/// Registers the database wipe with the session controller.
SessionEndHook databaseWipeHook(Ref ref) =>
    () => ref.read(appDatabaseProvider).wipe();
