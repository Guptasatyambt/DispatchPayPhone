import 'dart:async';
import 'dart:io';

import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/api/generated/models/order_view.dart';
import 'package:dispatchpay/core/api/idempotency.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/core/format/local_date.dart';
import 'package:dispatchpay/core/sync/connection_status.dart';
import 'package:dispatchpay/core/sync/sync_controller.dart';
import 'package:dispatchpay/core/sync/sync_store.dart';
import 'package:dispatchpay/core/tenancy/business_access.dart';
import 'package:dispatchpay/features/master_data/data/master_data_repository.dart';
import 'package:dispatchpay/features/orders/data/order_repository.dart';
import 'package:dispatchpay/features/stock/presentation/stock_document_screen.dart';
import 'package:dispatchpay/features/voice/data/voice_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../orders/orders_test.dart' show FakeOrders, enter, reveal, tapVisible;

/// The orders fake, with the sync endpoints serving its records, and a switch
/// that makes the whole server unreachable.
class FakeSyncedOrders extends FakeOrders {
  bool down = false;
  bool refuseInward = false;

  /// Adds Amul milk, a product tracked in batches, with batch B-099.
  void addMilk() => products['p3'] = {
    'id': 'p3',
    'sku': 'MILK-1L',
    'name': 'Amul milk',
    'baseUnit': 'PCS',
    'status': 'ACTIVE',
    'batchTracked': true,
  };
  Map<String, Object?> Function(Map<String, Object?> command)? answer;
  final commands = <Map<String, Object?>>[];

  @override
  Future<FakeResponse?> handle(RequestOptions o) async {
    if (down) throw const SocketException('no route to host');
    switch (o.path) {
      case '/v1/stock/inwards':
        return refuseInward
            ? FakeResponse(422, problem(422, 'VALIDATION_FAILED'))
            : const FakeResponse(201, {'id': 'doc1', 'lines': <Object?>[]});
      case '/v1/products/p3/batches':
        return const FakeResponse(200, [
          {
            'id': 'id-B-099',
            'batchNumber': 'B-099',
            'expiryDate': '2027-03-31',
            'cost': {'buyingPrice': 5800},
            'version': 0,
          },
        ]);
      case '/v1/sync/snapshot':
        return FakeResponse(200, {
          'items': [
            for (final g in godowns) {'type': 'GODOWN', 'id': g['id'], 'op': 'UPSERT', 'data': g},
            {
              'type': 'CUSTOMER',
              'id': 'c1',
              'op': 'UPSERT',
              'data': {'id': 'c1', 'username': 'ravi', 'name': 'Ravi Stores', 'version': 0},
            },
            for (final p in products.values) {'type': 'PRODUCT', 'id': p['id'], 'op': 'UPSERT', 'data': p},
            for (final order in orders.values) {'type': 'ORDER', 'id': order['id'], 'op': 'UPSERT', 'data': order},
          ],
          'nextCursor': null,
          'done': true,
          'changesCursor': 'c0',
        });
      case '/v1/sync/changes':
        return const FakeResponse(200, {'changes': <Object?>[], 'nextCursor': 'c0', 'hasMore': false});
      case '/v1/sync/commands':
        final sent = (requestBody(o)['commands']! as List).cast<Map<String, Object?>>();
        commands.addAll(sent);
        return FakeResponse(200, {
          'results': [
            for (final c in sent)
              {'clientCommandId': c['clientCommandId'], 'type': c['type'], 'status': 'ACCEPTED', ...?answer?.call(c)},
          ],
        });
    }
    return super.handle(o);
  }
}

/// Runs a sync to the end. Not awaited directly: the database's work moves
/// on only while the test pumps.
Future<void> syncAndSettle(WidgetTester tester, AppHarness h) async {
  var done = false;
  unawaited(h.container.read(syncControllerProvider.notifier).syncNow().whenComplete(() => done = true));
  for (var i = 0; i < 100 && !done; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
  expect(done, isTrue, reason: 'sync did not finish');
  await tester.pumpAndSettle();
}

/// Opens the app online, downloads the copy, then loses the connection.
Future<(AppHarness, FakeSyncedOrders)> goOffline(
  WidgetTester tester, {
  FakeSyncedOrders? data,
  Future<void> Function(AppHarness h)? whileOnline,
}) async {
  data ??= FakeSyncedOrders();
  final backend = FakeBackend()..onRequest = data.handle;
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  await syncAndSettle(tester, h);
  await whileOnline?.call(h);
  data.down = true;
  h.backend.unreachable = true;
  h.container.read(connectionStatusProvider.notifier).unreachable();
  await tester.pumpAndSettle();
  return (h, data);
}

/// Lets database reads behind the screen finish, then settles.
Future<void> pumpSome(WidgetTester tester) async {
  for (var i = 0; i < 20; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
  await tester.pumpAndSettle();
}

/// Waits for [work] (database work moves on only while the test pumps).
Future<T> settle<T>(WidgetTester tester, Future<T> work) async {
  T? value;
  var done = false;
  unawaited(work.then((v) => (value, done) = (v, true)));
  for (var i = 0; i < 100 && !done; i++) {
    await tester.pump(const Duration(milliseconds: 10));
  }
  expect(done, isTrue, reason: 'did not finish');
  await tester.pumpAndSettle();
  return value as T;
}

OrderDraft draftFor(String date) => OrderDraft(
  customerId: 'c1',
  godownId: 'g1',
  requestedDate: LocalDate.parse(date),
  lines: [
    OrderLineDraft(
      productId: 'p1',
      productName: 'Lux soap',
      sku: 'LUX-100',
      baseUnit: 'PCS',
      quantity: Decimal.fromInt(2),
    ),
  ],
);

/// Opens the receive-stock form with [quantity] of Amul milk in batch [batch].
Future<void> receiveMilk(WidgetTester tester, {required String batch, required String quantity}) async {
  final navigator = tester.state<NavigatorState>(find.byType(Navigator).last);
  unawaited(
    navigator.push(
      MaterialPageRoute<void>(
        builder: (_) => const StockDocumentScreen(kind: StockDocumentKind.inward, godownId: 'g1'),
      ),
    ),
  );
  await pumpSome(tester);
  await tapVisible(tester, find.text('Add product'));
  await pumpSome(tester);
  await tester.tap(find.text('Amul milk').last);
  await pumpSome(tester);
  await enter(tester, 'Batch number', batch);
  await enter(tester, 'Quantity', quantity);
  await tester.tap(find.text('Review'));
  await pumpSome(tester);
}

/// Back online, as the phone sees it.
Future<void> goOnline(WidgetTester tester, AppHarness h, FakeSyncedOrders data) async {
  data.down = false;
  h.backend.unreachable = false;
  h.container.read(connectionStatusProvider.notifier).reachable();
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('offline, orders and their details come from the phone', (tester) async {
    final (h, _) = await goOffline(tester);
    final before = h.backend.requests.length;
    expect(find.text('Offline: showing what is saved on this phone.'), findsOneWidget);

    h.container.read(routerProvider).go('/f/orders');
    await tester.pumpAndSettle();
    expect(find.textContaining('SO-000001'), findsWidgets);
    await tester.tap(find.textContaining('SO-000001').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Lux soap'), findsWidgets);
    // Known to be offline: the order was not even asked for (only what the
    // phone does not keep, like the record's history, is tried).
    expect(h.backend.requests.skip(before).where((r) => r.path.startsWith('/v1/orders')), isEmpty);
  });

  testWidgets('the business opens offline with what was known last time', (tester) async {
    final (h, _) = await goOffline(tester);
    h.container
      ..invalidate(meProvider)
      ..invalidate(businessAccessProvider);
    await tester.pumpAndSettle();
    expect(h.container.read(businessAccessProvider).value?.businessId, 'b1');
    expect(find.text('Offline: showing what is saved on this phone.'), findsOneWidget);
  });

  testWidgets('the sync screen says it is offline and cannot sync until back online', (tester) async {
    final (h, data) = await goOffline(tester);
    h.container.read(routerProvider).go(AppFeature.offlineSync.path);
    await tester.pumpAndSettle();
    expect(find.text('Offline'), findsOneWidget);
    expect(find.textContaining('Last synced'), findsOneWidget);
    expect(find.text('Nothing is waiting. Everything done on this phone has reached the server.'), findsOneWidget);

    data.down = false;
    h.backend.unreachable = false;
    h.container.read(connectionStatusProvider.notifier).reachable();
    await tester.pumpAndSettle();
    expect(find.text('Online'), findsOneWidget);
    await tester.tap(find.text('Sync now'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/sync/changes').queryParameters['cursor'], 'c0');
  });

  testWidgets('an order made offline waits on the phone, then the server copy replaces it', (tester) async {
    final (h, data) = await goOffline(tester);
    final order = await settle(
      tester,
      h.container.read(orderRepositoryProvider).create(draftFor('2026-12-12'), CommandKey()),
    );
    final id = order.id!;
    expect(order.number, isNull);

    h.container.read(routerProvider).go('/f/orders');
    await pumpSome(tester);
    await tester.tap(find.text('Drafts'));
    await pumpSome(tester);
    await tester.scrollUntilVisible(find.text('Waiting to sync'), 100, scrollable: find.byType(Scrollable).first);
    await pumpSome(tester);
    expect(find.text('Waiting to sync'), findsOneWidget);
    await tester.tap(find.text('Waiting to sync'));
    await pumpSome(tester);
    expect(find.text("Saved on this phone, not yet on the server. It isn't done until it syncs."), findsOneWidget);

    await goOnline(tester, h, data);
    data.answer = (c) => {
      'resourceType': 'ORDER',
      'resourceId': (c['payload']! as Map)['id'],
      'result': {
        'id': (c['payload']! as Map)['id'],
        'number': 'SO-000002',
        'status': 'DRAFT',
        'version': 0,
        'customer': {'id': 'c1', 'name': 'Ravi Stores'},
        'godownName': 'Main godown',
        'lines': <Object?>[],
      },
    };
    await syncAndSettle(tester, h);
    expect(data.commands.single['type'], 'ORDER_DRAFT_CREATE');
    expect((data.commands.single['payload']! as Map)['id'], id);
    expect((data.commands.single['payload']! as Map)['customerId'], 'c1');
    expect(find.text("Saved on this phone, not yet on the server. It isn't done until it syncs."), findsNothing);
    final store = h.container.read(offlineStoreProvider)!;
    expect(await settle(tester, store.pendingIds()), isEmpty);
    final saved = await settle(tester, store.one(SyncType.order, id));
    expect(OrderView.fromJson(saved!).number, 'SO-000002');
  });

  testWidgets('a refused create holds back the change after it until it is given up', (tester) async {
    final (h, data) = await goOffline(tester);
    final repository = h.container.read(orderRepositoryProvider);
    final order = await settle(tester, repository.create(draftFor('2026-12-12'), CommandKey()));
    await settle(tester, repository.updateDraft(order, draftFor('2026-12-14'), CommandKey()));

    await goOnline(tester, h, data);
    // The server refuses the create, so the update after it cannot run.
    data.answer = (c) => c['type'] == 'ORDER_DRAFT_CREATE'
        ? {
            'status': 'REJECTED',
            'error': {'code': 'VALIDATION_FAILED', 'message': 'The customer is blocked.'},
          }
        : {
            'status': 'CONFLICT',
            'error': {'code': 'DEPENDENCY_FAILED', 'message': 'An earlier command failed.'},
          };
    await syncAndSettle(tester, h);
    expect(data.commands.map((c) => c['type']), ['ORDER_DRAFT_CREATE', 'ORDER_DRAFT_UPDATE']);
    expect(find.text('2 actions were not accepted.'), findsOneWidget);

    h.container.read(routerProvider).go(AppFeature.offlineSync.path);
    await pumpSome(tester);
    await tester.scrollUntilVisible(find.text('Needs a look'), 100, scrollable: find.byType(Scrollable).first);
    await pumpSome(tester);
    expect(find.text('Not accepted'), findsOneWidget);
    expect(find.text('Needs a look'), findsOneWidget);
    expect(find.textContaining('An earlier change to the same record was not accepted'), findsOneWidget);
    await tester.tap(find.text('Not accepted'));
    await pumpSome(tester);
    await tester.tap(find.text('Give it up'));
    await pumpSome(tester);
    await settle(tester, Future<void>.delayed(Duration.zero));
    expect(find.text('Nothing is waiting. Everything done on this phone has reached the server.'), findsOneWidget);
    final store = h.container.read(offlineStoreProvider)!;
    expect(await settle(tester, store.one(SyncType.order, order.id!)), isNull);
  });

  testWidgets('a conflict is sent again with a new command id', (tester) async {
    final data = FakeSyncedOrders();
    final draftId = data.addDraft();
    final backend = FakeBackend()..onRequest = data.handle;
    final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
    await syncAndSettle(tester, h);
    data.down = true;
    h.backend.unreachable = true;
    h.container.read(connectionStatusProvider.notifier).unreachable();
    await pumpSome(tester);

    final repository = h.container.read(orderRepositoryProvider);
    final order = await settle(tester, repository.order(draftId));
    await settle(tester, repository.updateDraft(order, draftFor('2026-12-15'), CommandKey()));

    await goOnline(tester, h, data);
    data.answer = (c) => {
      'status': 'CONFLICT',
      'error': {'code': 'VERSION_CONFLICT', 'message': 'Changed by someone else.'},
    };
    await syncAndSettle(tester, h);
    final first = data.commands.single;
    expect(first['type'], 'ORDER_DRAFT_UPDATE');
    expect(first['expectedVersion'], 0);

    h.container.read(routerProvider).go(AppFeature.offlineSync.path);
    await pumpSome(tester);
    await tester.scrollUntilVisible(find.text('Needs a look'), 100, scrollable: find.byType(Scrollable).first);
    await pumpSome(tester);
    await tester.tap(find.text('Needs a look'));
    await pumpSome(tester);
    data.answer = null;
    await tester.tap(find.text('Send again'));
    await pumpSome(tester);
    await syncAndSettle(tester, h);
    expect(data.commands, hasLength(2));
    expect(data.commands.last['clientCommandId'], isNot(first['clientCommandId']));
    expect(find.text('Nothing is waiting. Everything done on this phone has reached the server.'), findsOneWidget);
  });

  testWidgets('a voice command typed offline joins the recent commands once accepted', (tester) async {
    final (h, data) = await goOffline(tester);
    final command = await settle(
      tester,
      h.container
          .read(voiceRepositoryProvider)
          .submit(
            transcript: 'Ravi ko 2 Lux',
            locale: 'hi-IN',
            capturedAt: DateTime.utc(2026, 12, 6),
            key: CommandKey(),
          ),
    );
    expect(command.id, isNull);
    expect(h.container.read(voiceHistoryProvider), isEmpty);

    await goOnline(tester, h, data);
    data.answer = (c) => {'resourceType': 'VOICE_COMMAND', 'resourceId': 'vc1'};
    await syncAndSettle(tester, h);
    expect(data.commands.single['type'], 'VOICE_COMMAND_SUBMIT');
    expect((data.commands.single['payload']! as Map)['transcript'], 'Ravi ko 2 Lux');
    expect(h.container.read(voiceHistoryProvider).single.id, 'vc1');
  });

  testWidgets('a new batch received offline needs its expiry at once, and is sent with it', (tester) async {
    final (h, data) = await goOffline(tester, data: FakeSyncedOrders()..addMilk());
    await receiveMilk(tester, batch: 'B-101', quantity: '12');
    expect(find.text('You are offline: enter the expiry date printed on the pack.'), findsOneWidget);
    expect(find.byType(AlertDialog), findsNothing);

    await tapVisible(tester, find.text('Expiry date'));
    await tester.tap(find.text('25'));
    await tester.tap(find.text('OK'));
    await pumpSome(tester);
    await tester.tap(find.text('Review'));
    await pumpSome(tester);
    await tester.tap(find.text('Save stock'));
    await pumpSome(tester);
    expect(find.text("Saved on this phone. It will be sent when you're back online."), findsOneWidget);

    await goOnline(tester, h, data);
    await syncAndSettle(tester, h);
    expect(data.commands.single['type'], 'STOCK_INWARD');
    final line = ((data.commands.single['payload']! as Map)['lines'] as List).single as Map;
    expect((line['productId'], line['quantity'], line['batchNumber']), ('p3', '12', 'B-101'));
    expect(line['expiryDate'], matches(RegExp(r'^\d{4}-\d{2}-25$')));
  });

  testWidgets('a batch seen before is known offline, without its buying price', (tester) async {
    final (h, data) = await goOffline(
      tester,
      data: FakeSyncedOrders()..addMilk(),
      whileOnline: (h) async {
        final screen = h.container.listen(productBatchesProvider('p3'), (_, _) {});
        final batches = await settle(tester, h.container.read(productBatchesProvider('p3').future));
        screen.close();
        expect(batches.single.cost?.buyingPrice, 5800);
      },
    );
    await tester.pumpAndSettle();
    final screen = h.container.listen(productBatchesProvider('p3'), (_, _) {});
    addTearDown(screen.close);
    final kept = await settle(tester, h.container.read(productBatchesProvider('p3').future));
    expect((kept.single.batchNumber, kept.single.cost), ('B-099', null));

    await receiveMilk(tester, batch: 'b-099', quantity: '6');
    await tester.tap(find.text('Save stock'));
    await pumpSome(tester);
    await goOnline(tester, h, data);
    await syncAndSettle(tester, h);
    final line = ((data.commands.single['payload']! as Map)['lines'] as List).single as Map;
    expect((line['batchNumber'], line['expiryDate']), ('B-099', null));
  });

  /// Receives B-101 offline, has the server refuse it, and opens what it says.
  Future<(AppHarness, FakeSyncedOrders)> refuseMilk(WidgetTester tester) async {
    final (h, data) = await goOffline(tester, data: FakeSyncedOrders()..addMilk());
    await receiveMilk(tester, batch: 'B-101', quantity: '12');
    await tapVisible(tester, find.text('Expiry date'));
    await tester.tap(find.text('25'));
    await tester.tap(find.text('OK'));
    await pumpSome(tester);
    await reveal(tester, find.widgetWithText(TextField, 'Note (optional)'));
    await enter(tester, 'Note (optional)', 'Second van');
    await tester.tap(find.text('Review'));
    await pumpSome(tester);
    await tester.tap(find.text('Save stock'));
    await pumpSome(tester);

    await goOnline(tester, h, data);
    data.answer = (c) => {
      'status': 'REJECTED',
      'error': {'code': 'VALIDATION_FAILED', 'message': 'The expiry date does not match the batch.'},
    };
    await syncAndSettle(tester, h);
    data.answer = null;
    h.container.read(routerProvider).go(AppFeature.offlineSync.path);
    await pumpSome(tester);
    await tester.pump(const Duration(seconds: 5)); // the saved notice goes
    await pumpSome(tester);
    await tapVisible(tester, find.text('Not accepted'));
    await pumpSome(tester);
    return (h, data);
  }

  testWidgets('a refused inward shows what it held and is corrected without typing it again', (tester) async {
    final (h, data) = await refuseMilk(tester);
    expect(find.textContaining('12 PCS  Amul milk · Batch B-101 · Expires'), findsOneWidget);
    expect(find.text('Second van'), findsOneWidget);
    await tester.tap(find.text('Correct and send again'));
    await pumpSome(tester);
    expect(find.text('The expiry date does not match the batch.'), findsOneWidget);
    await enter(tester, 'Batch number', 'B-102');
    await tester.tap(find.text('Review'));
    await pumpSome(tester);
    await tester.tap(find.text('Save stock'));
    await pumpSome(tester);
    await tester.tap(find.text('OK'));
    await pumpSome(tester);

    // Sent directly, once; the refused one is gone.
    final body = requestBody(h.backend.lastRequest('POST', '/v1/stock/inwards'));
    final line = (body['lines']! as List).single as Map;
    expect((body['godownId'], body['note']), ('g1', 'Second van'));
    expect((line['productId'], line['quantity'], line['batchNumber']), ('p3', '12', 'B-102'));
    expect(line['expiryDate'], endsWith('-25'));
    expect(await settle(tester, h.container.read(offlineStoreProvider)!.commands()), isEmpty);
    expect(data.commands, hasLength(1));
  });

  testWidgets('a refused inward stays when its correction is refused or left', (tester) async {
    final (h, data) = await refuseMilk(tester);
    data.refuseInward = true;
    await tester.tap(find.text('Correct and send again'));
    await pumpSome(tester);
    await tester.tap(find.text('Review'));
    await pumpSome(tester);
    await tester.tap(find.text('Save stock'));
    await pumpSome(tester);
    await tester.pageBack();
    await pumpSome(tester);
    final left = await settle(tester, h.container.read(offlineStoreProvider)!.commands());
    expect(left.single.status, QueuedStatus.rejected);
  });
}
