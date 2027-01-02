import 'dart:convert';
import 'dart:io';

import 'package:dio/dio.dart';
import 'package:dispatchpay/core/api/generated/clients/m12_offline_sync_client.dart';
import 'package:dispatchpay/core/db/app_database.dart';
import 'package:dispatchpay/core/errors/app_failure.dart';
import 'package:dispatchpay/core/sync/sync_engine.dart';
import 'package:dispatchpay/core/sync/sync_store.dart';
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/fake_adapter.dart';

Map<String, Object?> upsert(String type, String id, [Map<String, Object?>? data]) => {
  'type': type,
  'id': id,
  'op': 'UPSERT',
  'data': data ?? {'id': id, 'version': 0},
};

Map<String, Object?> tombstone(String type, String id) => {'type': type, 'id': id, 'op': 'DELETE', 'data': null};

/// The sync endpoints, scripted per test.
class FakeSyncServer {
  /// Snapshot items, served [pageSize] at a time with cursors `s1`, `s2`, …
  List<Map<String, Object?>> snapshot = [];
  int pageSize = 2;

  /// Snapshot pages to fail (by cursor) once, as a dropped connection.
  final failSnapshotAt = <String>{};

  /// Fails the next request for a snapshot's first page.
  bool failFirstSnapshot = false;

  /// Change pages, served in turn; the last one repeats (empty) once used up.
  final changes = <Map<String, Object?>>[];

  /// Answers a commands request; the default accepts everything.
  Map<String, Object?> Function(Map<String, Object?> command)? answer;

  /// Fails the next commands request after applying it, as a lost response.
  bool loseNextResponse = false;

  /// Commands applied once already, by client id: answered as replayed.
  final applied = <String, Map<String, Object?>>{};
  final batches = <List<String>>[];
  final requests = <RequestOptions>[];

  Future<FakeResponse> handle(RequestOptions o) async {
    requests.add(o);
    switch (o.path) {
      case '/v1/sync/snapshot':
        final cursor = o.queryParameters['cursor'] as String?;
        if (cursor != null && failSnapshotAt.remove(cursor)) throw const SocketException('connection dropped');
        if (cursor == null && failFirstSnapshot) {
          failFirstSnapshot = false;
          throw const SocketException('connection dropped');
        }
        final start = cursor == null ? 0 : int.parse(cursor.substring(1)) * pageSize;
        final end = (start + pageSize).clamp(0, snapshot.length);
        final done = end >= snapshot.length;
        return FakeResponse(200, {
          'items': snapshot.sublist(start, end),
          'nextCursor': done ? null : 's${end ~/ pageSize}',
          'done': done,
          'changesCursor': done ? 'c0' : null,
        });
      case '/v1/sync/changes':
        if (changes.isEmpty) {
          return FakeResponse(200, {
            'changes': <Object?>[],
            'nextCursor': o.queryParameters['cursor'],
            'hasMore': false,
          });
        }
        final page = changes.removeAt(0);
        if (page['status'] == 410) return FakeResponse(410, problem(410, 'RESYNC_REQUIRED'));
        return FakeResponse(200, page);
      case '/v1/sync/commands':
        final commands = ((jsonDecode(jsonEncode(o.data)) as Map)['commands'] as List).cast<Map<String, Object?>>();
        batches.add([for (final c in commands) c['clientCommandId']! as String]);
        final results = <Map<String, Object?>>[];
        for (final c in commands) {
          final id = c['clientCommandId']! as String;
          final stored = applied[id];
          if (stored != null) {
            results.add({...stored, 'replayed': true});
            continue;
          }
          final result = {'clientCommandId': id, 'type': c['type'], 'replayed': false, ...?answer?.call(c)};
          result.putIfAbsent('status', () => 'ACCEPTED');
          if (result['status'] == 'ACCEPTED') applied[id] = result;
          results.add(result);
        }
        if (loseNextResponse) {
          loseNextResponse = false;
          throw const SocketException('response lost');
        }
        return FakeResponse(200, {'receivedAt': '2026-12-06T10:00:00Z', 'results': results});
    }
    return FakeResponse(404, problem(404, 'NOT_FOUND'));
  }
}

void main() {
  late AppDatabase db;
  late FakeSyncServer server;
  late SyncEngine engine;
  late OfflineStore store;
  const scope = TenantScope(userId: 'u1', businessId: 'b1');
  final now = DateTime.utc(2026, 12, 6, 10);

  setUp(() {
    db = AppDatabase(NativeDatabase.memory());
    server = FakeSyncServer();
    final dio = Dio(BaseOptions(baseUrl: 'https://api.test'))..httpClientAdapter = FakeAdapter(server.handle);
    engine = SyncEngine(M12OfflineSyncClient(dio), db, scope, () => now);
    store = OfflineStore(db, scope, () => now);
  });
  tearDown(() => db.close());

  Future<List<String>> ids(String type) async => [for (final r in await store.all(type)) r['id']! as String]..sort();

  group('download', () {
    test('takes a snapshot page by page, then follows the change feed', () async {
      server.snapshot = [
        upsert(SyncType.godown, 'g1'),
        upsert(SyncType.product, 'p1'),
        upsert(SyncType.product, 'p2'),
        upsert(SyncType.order, 'o1'),
      ];
      server.changes.addAll([
        {
          'changes': [upsert(SyncType.product, 'p3'), tombstone(SyncType.product, 'p1')],
          'nextCursor': 'c1',
          'hasMore': true,
        },
        {'changes': <Object?>[], 'nextCursor': 'c2', 'hasMore': false},
      ]);
      await engine.pull();

      expect(await ids(SyncType.product), ['p2', 'p3']);
      expect(await ids(SyncType.order), ['o1']);
      final cursor = (await db.syncCursor(scope))!;
      // Kept even though the last page brought nothing.
      expect((cursor.changesCursor, cursor.snapshotCursor, cursor.lastSyncedAt), ('c2', null, now));
      expect(
        [for (final r in server.requests) '${r.path.split('/').last}:${r.queryParameters['cursor']}'],
        ['snapshot:null', 'snapshot:s1', 'changes:c0', 'changes:c1'],
      );
    });

    test('an interrupted snapshot resumes where it stopped', () async {
      server.snapshot = [for (var i = 1; i <= 5; i++) upsert(SyncType.customer, 'k$i')];
      server.failSnapshotAt.add('s2');
      await expectLater(engine.pull(), throwsA(isA<AppFailure>()));
      expect((await db.syncCursor(scope))!.snapshotCursor, 's2');
      expect(await ids(SyncType.customer), ['k1', 'k2', 'k3', 'k4']);

      server.requests.clear();
      await engine.pull();
      expect(server.requests.first.queryParameters['cursor'], 's2');
      expect(await ids(SyncType.customer), ['k1', 'k2', 'k3', 'k4', 'k5']);
      expect((await db.syncCursor(scope))!.changesCursor, 'c0');
    });

    test('a scope change drops the downloaded copy and takes a new snapshot, keeping unsent work', () async {
      server.snapshot = [upsert(SyncType.godown, 'g1'), upsert(SyncType.godown, 'g2')];
      await engine.pull();
      await store.queue(
        type: SyncCommandType.orderDraftCreate,
        payload: {'id': 'o9'},
        target: (SyncType.order, 'o9'),
        local: {'id': 'o9', 'status': 'DRAFT'},
      );

      // The owner took godown g2 away from this worker.
      server.snapshot = [upsert(SyncType.godown, 'g1')];
      server.changes.add({
        'changes': [
          {'op': 'SCOPE_CHANGED'},
        ],
        'nextCursor': 'c9',
        'hasMore': false,
      });
      await engine.pull();
      expect(await ids(SyncType.godown), ['g1']);
      expect(await ids(SyncType.order), ['o9']);
      expect((await db.syncCursor(scope))!.changesCursor, 'c0');
    });

    Future<void> makeOutdated() => db.customStatement('UPDATE sync_states SET copy_version = 1');

    test('a copy made for an older app version is downloaded afresh, once', () async {
      server.snapshot = [upsert(SyncType.product, 'p1')];
      await engine.pull();
      await store.queue(type: SyncCommandType.stockInward, payload: {'n': 1});
      await makeOutdated();
      server.snapshot = [
        upsert(SyncType.product, 'p1', {'id': 'p1', 'batchTracked': true}),
      ];

      // No answer: the old copy stays usable.
      server.failFirstSnapshot = true;
      await expectLater(engine.pull(), throwsA(isA<AppFailure>()));
      expect(await store.hasCopy(), isTrue);
      expect(await ids(SyncType.product), ['p1']);

      await engine.pull();
      expect((await store.one(SyncType.product, 'p1'))!['batchTracked'], true);
      expect(await store.commands(), hasLength(1));

      server.requests.clear();
      await engine.pull();
      expect([for (final r in server.requests) r.path], ['/v1/sync/changes']);
    });

    test('an unfinished download from an older app version starts over', () async {
      server.snapshot = [for (var i = 1; i <= 5; i++) upsert(SyncType.product, 'p$i')];
      server.failSnapshotAt.add('s2');
      await expectLater(engine.pull(), throwsA(isA<AppFailure>()));
      await makeOutdated();
      server.requests.clear();
      await engine.pull();
      expect(server.requests.first.queryParameters['cursor'], isNull);
      expect(await ids(SyncType.product), hasLength(5));
    });

    test('a cursor older than the kept changes starts a new snapshot', () async {
      await db.saveSyncCursor(scope, changesCursor: 'old', snapshotCursor: null);
      await db.putServerRecord(scope, SyncType.product, 'gone', '{"id":"gone"}', now);
      server.snapshot = [upsert(SyncType.product, 'p1')];
      server.changes.add({'status': 410});
      await engine.pull();
      expect(await ids(SyncType.product), ['p1']);
      expect((await db.syncCursor(scope))!.changesCursor, 'c0');
    });
  });

  group('upload', () {
    Future<String> queueUpdate(String orderId, {int version = 0}) => store.queue(
      type: SyncCommandType.orderDraftUpdate,
      payload: {'orderId': orderId, 'note': 'call first'},
      expectedVersion: version,
      target: (SyncType.order, orderId),
      local: {'id': orderId, 'note': 'call first', 'version': version + 1},
    );

    test('sends the queue in order, in batches of 50', () async {
      for (var i = 0; i < 120; i++) {
        await store.queue(type: SyncCommandType.stockInward, payload: {'n': i});
      }
      final order = [for (final c in await store.commands()) c.clientCommandId];
      await engine.push();
      expect([for (final b in server.batches) b.length], [50, 50, 20]);
      expect(server.batches.expand((b) => b).toList(), order);
      expect(await store.commands(), isEmpty);
    });

    test('an accepted action replaces the local copy with the server record', () async {
      await db.putServerRecord(scope, SyncType.order, 'o1', '{"id":"o1","note":null,"version":0}', now);
      await queueUpdate('o1');
      expect((await store.one(SyncType.order, 'o1'))!['note'], 'call first');
      expect(await store.pendingIds(), {'o1'});

      server.answer = (c) => {
        'resourceType': 'ORDER',
        'resourceId': 'o1',
        'result': {'id': 'o1', 'note': 'call first', 'version': 1},
      };
      await engine.push();
      final row = (await db.record(scope, SyncType.order, 'o1'))!;
      expect((row.localJson, (jsonDecode(row.serverJson!) as Map)['version']), (null, 1));
      expect(await store.pendingIds(), isEmpty);
    });

    test('refused actions keep their error, and later actions on that record wait', () async {
      await queueUpdate('o1');
      await queueUpdate('o1', version: 1);
      await store.queue(type: SyncCommandType.stockInward, payload: {'n': 1});
      // The server itself holds back the second one in the same batch.
      server.answer = (c) => switch (c['expectedVersion']) {
        0 => {
          'status': 'CONFLICT',
          'error': {'code': 'VERSION_CONFLICT', 'message': 'changed'},
        },
        1 => {
          'status': 'CONFLICT',
          'error': {'code': 'DEPENDENCY_FAILED', 'message': 'earlier failed'},
        },
        _ => const {},
      };
      await engine.push();
      var queue = await store.commands();
      expect(
        [for (final c in queue) (c.status, c.errorCode)],
        [(QueuedStatus.conflict, ErrorCodes.versionConflict), (QueuedStatus.conflict, ErrorCodes.dependencyFailed)],
      );

      // Only one is refused now: the other stays queued and is not sent.
      await db.requeueCommand(scope, queue[1].clientCommandId, newClientCommandId: 'c-retry-0001');
      server.batches.clear();
      await engine.push();
      expect(server.batches, isEmpty);
      queue = await store.commands();
      expect(SyncEngine.sendable(queue), isEmpty);
      expect(queue[1].status, QueuedStatus.pending);
    });

    test('after a lost response the same actions go again and are not applied twice', () async {
      await store.queue(type: SyncCommandType.stockInward, payload: {'n': 1});
      await store.queue(type: SyncCommandType.stockInward, payload: {'n': 2});
      server.loseNextResponse = true;
      await expectLater(engine.push(), throwsA(isA<AppFailure>()));
      expect(await store.commands(), hasLength(2));

      await engine.push();
      expect(server.batches, hasLength(2));
      expect(server.batches[1], server.batches[0]);
      expect(server.applied, hasLength(2));
      expect(await store.commands(), isEmpty);
    });
  });
}
