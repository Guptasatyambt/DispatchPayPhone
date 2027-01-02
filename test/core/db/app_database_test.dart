import 'package:dispatchpay/core/db/app_database.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  late AppDatabase db;
  final now = DateTime.utc(2026, 12, 6);
  const a = TenantScope(userId: 'u1', businessId: 'b1');
  const b = TenantScope(userId: 'u1', businessId: 'b2');
  const otherUser = TenantScope(userId: 'u2', businessId: 'b1');

  setUp(() => db = AppDatabase(NativeDatabase.memory()));
  tearDown(() => db.close());

  test('drafts and cache are invisible outside their tenant scope', () async {
    await db.saveDraft(a, id: 'd1', kind: 'order.create', payloadJson: '{}', now: now);
    await db.putCache(a, 'godowns', '[1]', now);

    expect(await db.draftsOfKind(a, 'order.create'), hasLength(1));
    expect(await db.draftsOfKind(b, 'order.create'), isEmpty);
    expect(await db.draftsOfKind(otherUser, 'order.create'), isEmpty);
    expect(await db.draft(b, 'd1'), isNull);
    expect(await db.cached(b, 'godowns'), isNull);
    expect((await db.cached(a, 'godowns'))!.json, '[1]');

    // Deleting from another scope does nothing.
    await db.deleteDraft(b, 'd1');
    expect(await db.draft(a, 'd1'), isNotNull);
  });

  test('saving a draft again keeps its creation time', () async {
    await db.saveDraft(a, id: 'd1', kind: 'k', payloadJson: '{"v":1}', now: now);
    await db.saveDraft(a, id: 'd1', kind: 'k', payloadJson: '{"v":2}', now: now.add(const Duration(hours: 1)));
    final draft = (await db.draft(a, 'd1'))!;
    expect(draft.payloadJson, '{"v":2}');
    expect(draft.createdAt, now);
  });

  test('forgetBusiness removes one business, wipe removes everything', () async {
    await db.saveDraft(a, id: 'd1', kind: 'k', payloadJson: '{}', now: now);
    await db.saveDraft(b, id: 'd2', kind: 'k', payloadJson: '{}', now: now);
    await db.forgetBusiness('u1', 'b1');
    expect(await db.draft(a, 'd1'), isNull);
    expect(await db.draft(b, 'd2'), isNotNull);

    await db.putCache(b, 'x', '{}', now);
    await db.wipe();
    expect(await db.draft(b, 'd2'), isNull);
    expect(await db.cached(b, 'x'), isNull);
  });

  test('a synced record keeps its local copy over the server copy until it is dropped', () async {
    await db.putServerRecord(a, 'ORDER', 'o1', '{"v":"server"}', now);
    await db.putLocalRecord(a, 'ORDER', 'o1', '{"v":"local"}', now);
    await db.putServerRecord(a, 'ORDER', 'o1', '{"v":"server2"}', now);
    var row = (await db.record(a, 'ORDER', 'o1'))!;
    expect((row.serverJson, row.localJson), ('{"v":"server2"}', '{"v":"local"}'));
    expect(await db.record(b, 'ORDER', 'o1'), isNull);

    // Deleted on the server while a local action waits: the local copy stays.
    await db.dropServerRecord(a, 'ORDER', 'o1', now);
    row = (await db.record(a, 'ORDER', 'o1'))!;
    expect((row.serverJson, row.localJson), (null, '{"v":"local"}'));
    await db.dropLocalRecord(a, 'ORDER', 'o1', now);
    expect(await db.record(a, 'ORDER', 'o1'), isNull);
  });

  test('a reset drops server copies and cursors but keeps unsent local copies', () async {
    await db.putServerRecord(a, 'PRODUCT', 'p1', '{}', now);
    await db.putServerRecord(a, 'ORDER', 'o1', '{"v":1}', now);
    await db.putLocalRecord(a, 'ORDER', 'o1', '{"v":2}', now);
    await db.putServerRecord(b, 'PRODUCT', 'p1', '{}', now);
    await db.saveSyncCursor(a, changesCursor: 'c1', snapshotCursor: null, lastSyncedAt: now);

    await db.resetServerRecords(a);
    expect(await db.records(a, 'PRODUCT'), isEmpty);
    final order = (await db.record(a, 'ORDER', 'o1'))!;
    expect((order.serverJson, order.localJson), (null, '{"v":2}'));
    expect(await db.syncCursor(a), isNull);
    expect(await db.records(b, 'PRODUCT'), hasLength(1));
  });

  test('queued commands keep their order, and a refused one can be queued again under a new id', () async {
    for (final id in ['c-000001', 'c-000002']) {
      await db.enqueueCommand(a, clientCommandId: id, type: 'STOCK_INWARD', payloadJson: '{}', occurredAt: now);
    }
    await db.enqueueCommand(b, clientCommandId: 'c-000003', type: 'STOCK_INWARD', payloadJson: '{}', occurredAt: now);
    expect([for (final c in await db.queuedCommands(a)) c.clientCommandId], ['c-000001', 'c-000002']);

    await db.markCommand(a, 'c-000001', status: 'CONFLICT', errorCode: 'VERSION_CONFLICT', errorMessage: 'old');
    await db.requeueCommand(a, 'c-000001', newClientCommandId: 'c-000004', expectedVersion: 3);
    final first = (await db.queuedCommands(a)).first;
    expect(
      (first.clientCommandId, first.status, first.errorCode, first.expectedVersion),
      ('c-000004', 'PENDING', null, 3),
    );

    await db.removeCommand(a, 'c-000004');
    expect(await db.queuedCommands(a), hasLength(1));
    await db.wipe();
    expect(await db.queuedCommands(b), isEmpty);
  });

  test('a version 1 database gains the sync tables and keeps its drafts', () async {
    final old = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw
            ..execute(
              'CREATE TABLE drafts (id TEXT NOT NULL PRIMARY KEY, user_id TEXT NOT NULL, business_id TEXT NOT NULL, '
              'kind TEXT NOT NULL, payload_json TEXT NOT NULL, command_key_json TEXT NULL, created_at INTEGER NOT NULL, '
              'updated_at INTEGER NOT NULL)',
            )
            ..execute(
              'CREATE TABLE cache_entries (user_id TEXT NOT NULL, business_id TEXT NOT NULL, cache_key TEXT NOT NULL, '
              'json TEXT NOT NULL, fetched_at INTEGER NOT NULL, PRIMARY KEY (user_id, business_id, cache_key))',
            )
            ..execute(
              "INSERT INTO drafts VALUES ('d1', 'u1', 'b1', 'k', '{}', NULL, '${now.toIso8601String()}', "
              "'${now.toIso8601String()}')",
            )
            ..userVersion = 1;
        },
      ),
    );
    addTearDown(old.close);
    expect(await old.draft(a, 'd1'), isNotNull);
    await old.enqueueCommand(a, clientCommandId: 'c-000001', type: 'STOCK_INWARD', payloadJson: '{}', occurredAt: now);
    await old.putServerRecord(a, 'GODOWN', 'g1', '{}', now);
    expect(await old.queuedCommands(a), hasLength(1));
  });

  test('a version 2 database keeps its copy and queue, marked as made for an older app', () async {
    final old = AppDatabase(
      NativeDatabase.memory(
        setup: (raw) {
          raw
            ..execute(
              'CREATE TABLE sync_states (user_id TEXT NOT NULL, business_id TEXT NOT NULL, changes_cursor TEXT NULL, '
              'snapshot_cursor TEXT NULL, last_synced_at TEXT NULL, PRIMARY KEY (user_id, business_id))',
            )
            ..execute("INSERT INTO sync_states VALUES ('u1', 'b1', 'c7', NULL, NULL)")
            ..userVersion = 2;
        },
      ),
    );
    addTearDown(old.close);
    final kept = (await old.syncCursor(a))!;
    expect((kept.changesCursor, kept.copyVersion), ('c7', 1));
    await old.saveSyncCursor(a, changesCursor: 'c8', snapshotCursor: null);
    expect((await old.syncCursor(a))!.copyVersion, AppDatabase.copyVersion);
  });
}
