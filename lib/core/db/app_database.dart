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

@DriftDatabase(tables: [Drafts, CacheEntries])
class AppDatabase extends _$AppDatabase {
  AppDatabase(super.executor);

  /// The on-device database. Each flavor is a separate app, so dev, staging
  /// and prod never share this file.
  factory AppDatabase.open() => AppDatabase(driftDatabase(name: 'dispatchpay'));

  @override
  int get schemaVersion => 1;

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

  /// When the user loses access to a business (suspension, removal).
  Future<void> forgetBusiness(String userId, String businessId) => transaction(() async {
    await (delete(cacheEntries)..where((c) => c.userId.equals(userId) & c.businessId.equals(businessId))).go();
    await (delete(drafts)..where((d) => d.userId.equals(userId) & d.businessId.equals(businessId))).go();
  });

  /// On sign-out and session expiry: nothing of the previous user stays.
  Future<void> wipe() => transaction(() async {
    await delete(cacheEntries).go();
    await delete(drafts).go();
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
