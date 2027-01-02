import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/sync/connection_status.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../orders/orders_test.dart' show FakeOrders, choose, enter, reveal, tapVisible;

/// The dispatch, return and settings endpoints of one business, in memory;
/// orders, products, customers and godowns come from [orders].
class FakeDispatches {
  final orders = FakeOrders();
  final dispatches = <String, Map<String, Object?>>{};
  final returns = <String, Map<String, Object?>>{};
  int? windowDays;
  int nearExpiryDays = 30;

  /// When set, the next dispatch or return command is refused with this status and code.
  (int, String)? refuseNext;

  FakeDispatches() {
    dispatches['d1'] = _view(
      id: 'd1',
      status: 'DRAFT',
      orderId: 'o1',
      orderNumber: 'SO-000001',
      godownId: 'g1',
      lines: [_line('dl1', quantity: '2', orderLineId: 'o1-l1', confirmed: false)],
    );
    dispatches['d2'] = _view(
      id: 'd2',
      status: 'CONFIRMED',
      number: 'DSP-000001',
      godownId: 'g1',
      dispatchDate: '2026-12-05',
      reversibleUntil: '2026-12-09T00:00:00Z',
      lines: [_line('dl2', quantity: '3', confirmed: true)],
    );
  }

  static Map<String, Object?> batch(String number, String base, {String? expiry, bool picked = false}) => {
    'batchId': 'id-$number',
    'batchNumber': number,
    'expiryDate': expiry ?? '2027-06-30',
    'baseQuantity': base,
    'picked': picked,
    'reversedQuantity': '0',
    'returnedQuantity': '0',
  };

  /// Gives the line of dispatch [id] these batches.
  void setBatches(String id, List<Map<String, Object?>> batches) =>
      (dispatches[id]!['lines']! as List<Map<String, Object?>>).single['batches'] = batches;

  static Map<String, Object?> _line(
    String id, {
    required String quantity,
    String unit = 'BOX',
    String? orderLineId,
    required bool confirmed,
  }) {
    final factor = unit == 'BOX' ? 12 : 1;
    final base = (Decimal.parse(quantity) * Decimal.fromInt(factor)).toString();
    return {
      'id': id,
      'line': 1,
      'orderLineId': orderLineId,
      'productId': 'p1',
      'productName': 'Lux soap',
      'sku': 'LUX-100',
      'quantity': quantity,
      'unit': unit,
      'unitFactor': '$factor',
      'baseUnit': 'PCS',
      'baseQuantity': base,
      'reversedQuantity': '0',
      'returnedQuantity': '0',
      'outstandingQuantity': confirmed ? base : '0',
    };
  }

  Map<String, Object?> _view({
    required String id,
    required String status,
    String? number,
    String? orderId,
    String? orderNumber,
    required String godownId,
    String? dispatchDate,
    String? reversibleUntil,
    required List<Map<String, Object?>> lines,
  }) => {
    'id': id,
    'number': number,
    'status': status,
    'version': 0,
    'orderId': orderId,
    'orderNumber': orderNumber,
    'customer': {'id': 'c1', 'name': 'Ravi Stores'},
    'godownId': godownId,
    'godownName': godownId == 'g1' ? 'Main godown' : 'Station road',
    'dispatchDate': dispatchDate,
    'reversibleUntil': reversibleUntil,
    'lines': lines,
    'reversals': <Object?>[],
    'returns': <Object?>[],
    'history': [
      {'action': 'dispatch.create', 'occurredAt': '2026-12-05T10:00:00Z'},
    ],
  };

  Map<String, Object?> _summary(Map<String, Object?> v) => {
    for (final k in ['id', 'number', 'status', 'customer', 'godownId', 'godownName', 'orderId', 'orderNumber']) k: v[k],
    'dispatchDate': v['dispatchDate'],
    'lineCount': (v['lines']! as List<Object?>).length,
  };

  static List<String>? _wanted(RequestOptions o) {
    final status = o.queryParameters['status'] as List<Object?>?;
    return status == null ? null : (status.single! as String).split(',');
  }

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    if (o.method != 'GET' && (o.path.startsWith('/v1/dispatches') || o.path.startsWith('/v1/returns'))) {
      final refusal = refuseNext;
      if (refusal != null) {
        refuseNext = null;
        return FakeResponse(refusal.$1, problem(refusal.$1, refusal.$2));
      }
    }
    switch ((o.method, o.path)) {
      case ('GET', '/v1/dispatch-settings'):
        return FakeResponse(200, {'reversalWindowDays': windowDays, 'nearExpiryDays': nearExpiryDays});
      case ('PUT', '/v1/dispatch-settings'):
        final body = requestBody(o);
        // A setting left out is kept.
        if (body.containsKey('reversalWindowDays')) windowDays = body['reversalWindowDays'] as int?;
        if (body['nearExpiryDays'] case final int days) nearExpiryDays = days;
        return FakeResponse(200, {'reversalWindowDays': windowDays, 'nearExpiryDays': nearExpiryDays});
      case ('GET', '/v1/products/p1/batches'):
        return const FakeResponse(200, [
          {'id': 'id-B-099', 'batchNumber': 'B-099', 'expiryDate': '2026-12-10'},
          {'id': 'id-B-101', 'batchNumber': 'B-101', 'expiryDate': '2027-06-30'},
          {'id': 'id-B-200', 'batchNumber': 'B-200', 'expiryDate': '2027-09-30'},
        ]);
      case ('GET', '/v1/stock/batch-balances'):
        return const FakeResponse(200, {
          'items': [
            {
              'productId': 'p1',
              'godownId': 'g1',
              'batch': {'id': 'id-B-099', 'batchNumber': 'B-099'},
              'quantity': '6',
            },
            {
              'productId': 'p1',
              'godownId': 'g1',
              'batch': {'id': 'id-B-101', 'batchNumber': 'B-101'},
              'quantity': '24',
            },
          ],
          'page': 0,
          'size': 50,
          'totalElements': 2,
          'totalPages': 1,
        });
      case ('GET', '/v1/stock/balances'):
        return const FakeResponse(200, {
          'items': [
            {'productId': 'p1', 'godownId': 'g1', 'quantity': '30', 'baseUnit': 'PCS', 'sku': 'LUX-100'},
          ],
          'page': 0,
          'size': 50,
          'totalElements': 1,
          'totalPages': 1,
        });
      case ('GET', '/v1/dispatches'):
        final wanted = _wanted(o);
        return FakeResponse(200, {
          'items': [
            for (final v in dispatches.values.toList().reversed)
              if (wanted == null || wanted.contains(v['status'])) _summary(v),
          ],
          'nextCursor': null,
        });
      case ('POST', '/v1/dispatches'):
        final body = requestBody(o);
        final id = 'd${dispatches.length + 1}';
        dispatches[id] = _view(
          id: id,
          status: 'DRAFT',
          godownId: body['godownId']! as String,
          lines: [
            for (final (i, l) in (body['lines']! as List<Object?>).indexed)
              _line(
                '$id-l$i',
                quantity: (l! as Map<String, Object?>)['quantity']! as String,
                unit: (l as Map<String, Object?>)['unit'] as String? ?? 'PCS',
                confirmed: false,
              ),
          ],
        )..['vehicleNumber'] = body['vehicleNumber'];
        return FakeResponse(201, dispatches[id]);
      case ('GET', '/v1/returns'):
        final wanted = _wanted(o);
        return FakeResponse(200, {
          'items': [
            for (final r in returns.values.toList().reversed)
              if (wanted == null || wanted.contains(r['status'])) r,
          ],
          'nextCursor': null,
        });
      case ('POST', '/v1/returns'):
        final body = requestBody(o);
        final dispatch = dispatches[body['dispatchId']]!;
        final id = 'r${returns.length + 1}';
        final number = 'RET-00000${returns.length + 1}';
        final lines = <Map<String, Object?>>[];
        for (final raw in body['lines']! as List<Object?>) {
          final l = raw! as Map<String, Object?>;
          final line = (dispatch['lines']! as List<Map<String, Object?>>).firstWhere(
            (d) => d['id'] == l['dispatchLineId'],
          );
          final base = Decimal.parse(l['quantity']! as String) * Decimal.parse(line['unitFactor']! as String);
          line['returnedQuantity'] = (Decimal.parse(line['returnedQuantity']! as String) + base).toString();
          line['outstandingQuantity'] = (Decimal.parse(line['outstandingQuantity']! as String) - base).toString();
          lines.add({
            'id': '$id-l${lines.length + 1}',
            'dispatchLineId': line['id'],
            'productId': 'p1',
            'productName': 'Lux soap',
            'sku': 'LUX-100',
            'quantity': l['quantity'],
            'unit': line['unit'],
            'unitFactor': line['unitFactor'],
            'baseUnit': 'PCS',
            'baseQuantity': base.toString(),
          });
        }
        returns[id] = {
          'id': id,
          'number': number,
          'status': 'RECEIVED',
          'version': 0,
          'customer': {'id': 'c1', 'name': 'Ravi Stores'},
          'dispatch': {'id': dispatch['id'], 'number': dispatch['number']},
          'godownName': dispatch['godownName'],
          'creditNoteDecision': body['creditNoteDecision'] ?? 'PENDING',
          'note': body['note'],
          'receivedAt': '2026-12-06T10:00:00Z',
          'lines': lines,
        };
        dispatch['returns'] = [
          {'id': id, 'number': number, 'status': 'RECEIVED', 'receivedAt': '2026-12-06T10:00:00Z'},
        ];
        return FakeResponse(201, returns[id]);
    }
    if (segments.length >= 3 && segments[1] == 'returns') {
      final returned = returns[segments[2]]!;
      if (o.method == 'GET') return FakeResponse(200, returned);
      final body = requestBody(o);
      for (final raw in body['lines']! as List<Object?>) {
        final l = raw! as Map<String, Object?>;
        final line = (returned['lines']! as List<Map<String, Object?>>).firstWhere((r) => r['id'] == l['returnLineId']);
        final factor = Decimal.parse(line['unitFactor']! as String);
        final restocked = Decimal.parse(l['restockQuantity']! as String) * factor;
        line['restockedQuantity'] = restocked.toString();
        line['writtenOffQuantity'] = (Decimal.parse(line['baseQuantity']! as String) - restocked).toString();
        line['writeOffReason'] = l['writeOffReason'];
      }
      returned
        ..['status'] = 'INSPECTED'
        ..['version'] = 1
        ..['inspectedAt'] = '2026-12-06T11:00:00Z'
        ..['creditNoteDecision'] = body['creditNoteDecision'];
      return FakeResponse(200, returned);
    }
    if (segments.length >= 3 && segments[1] == 'dispatches') {
      final dispatch = dispatches[segments[2]]!;
      final action = segments.length > 3 ? segments[3] : null;
      final lines = dispatch['lines']! as List<Map<String, Object?>>;
      switch ((o.method, action)) {
        case ('GET', null):
          return FakeResponse(200, dispatch);
        case ('PATCH', null):
          final body = requestBody(o);
          final sent = body['lines']! as List<Object?>;
          for (final (i, raw) in sent.indexed) {
            lines[i]['quantity'] = (raw! as Map<String, Object?>)['quantity'];
          }
          dispatch['version'] = (dispatch['version']! as int) + 1;
          return FakeResponse(200, dispatch);
        case ('POST', 'confirm'):
          dispatch
            ..['status'] = 'CONFIRMED'
            ..['number'] = 'DSP-000002'
            ..['dispatchDate'] = '2026-12-06'
            ..['version'] = (dispatch['version']! as int) + 1;
          for (final l in lines) {
            l['outstandingQuantity'] = l['baseQuantity'];
          }
          return FakeResponse(200, dispatch);
        case ('POST', 'cancel'):
          final body = requestBody(o);
          dispatch
            ..['status'] = 'CANCELLED'
            ..['cancellation'] = {
              'reason': body['reason'],
              'note': body['note'],
              'cancelledAt': '2026-12-06T10:00:00Z',
            };
          return FakeResponse(200, dispatch);
        case ('POST', 'reverse'):
          final body = requestBody(o);
          for (final l in lines) {
            l['reversedQuantity'] = l['outstandingQuantity'];
            l['outstandingQuantity'] = '0';
          }
          dispatch
            ..['status'] = 'REVERSED'
            ..['reversals'] = [
              {
                'id': 'rv1',
                'reason': body['reason'],
                'reversedAt': '2026-12-06T10:00:00Z',
                'lines': [
                  for (final l in lines) {'dispatchLineId': l['id'], 'quantity': l['quantity'], 'unit': l['unit']},
                ],
              },
            ];
          return FakeResponse(200, dispatch);
      }
    }
    return orders.handle(o);
  }
}

Future<(AppHarness, FakeDispatches)> openAt(WidgetTester tester, String location, {FakeDispatches? data}) async {
  data ??= FakeDispatches();
  final backend = FakeBackend()..onRequest = data.handle;
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  h.container.read(routerProvider).go(location);
  await tester.pumpAndSettle();
  return (h, data);
}

/// Opens the dispatch listed first under [filter].
Future<void> openDispatch(WidgetTester tester, String filter) async {
  await tester.tap(find.widgetWithText(ChoiceChip, filter));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Ravi Stores').first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('lists drafts first, filters by status and searches by number', (tester) async {
    final (h, _) = await openAt(tester, '/f/dispatches');
    expect(h.backend.lastRequest('GET', '/v1/dispatches').queryParameters['status'], ['DRAFT']);
    expect(find.text('Dispatch draft · For order SO-000001 · Main godown'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Dispatched'));
    await tester.pumpAndSettle();
    expect(find.text('DSP-000001 · Without an order · Main godown · Dec 5, 2026'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'DSP');
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/dispatches').queryParameters['q'], 'DSP');
  });

  testWidgets('writes a dispatch without an order', (tester) async {
    final (h, data) = await openAt(tester, '/f/dispatches');
    await tester.tap(find.text('New dispatch'));
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('Save draft'));
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await tester.pumpAndSettle();
    expect(find.text('Choose a customer.'), findsOneWidget);
    expect(find.text('Choose a godown.'), findsOneWidget);
    await reveal(tester, find.text('Add at least one product.'));
    expect(h.backend.requests.where((r) => r.method == 'POST'), isEmpty);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Choose a customer'));
    await tester.tap(find.text('Ravi Stores').last);
    await tester.pumpAndSettle();
    await choose(tester, find.text('Dispatch from'), 'Station road');
    await tapVisible(tester, find.text('Add product'));
    await tester.tap(find.text('Lux soap').last);
    await tester.pumpAndSettle();
    await enter(tester, 'Quantity', '2');
    await choose(tester, find.text('PCS').last, 'BOX');
    await enter(tester, 'Vehicle number', 'MH12AB1234');

    await tapVisible(tester, find.text('Save draft'));
    final body = requestBody(h.backend.lastRequest('POST', '/v1/dispatches'));
    expect(body['customerId'], 'c1');
    expect(body['godownId'], 'g2');
    expect(body['vehicleNumber'], 'MH12AB1234');
    expect(body['dispatchDate'], isNull);
    final line = (body['lines']! as List<Object?>).single! as Map<String, Object?>;
    expect((line['productId'], line['quantity'], line['unit']), ('p1', '2', 'BOX'));

    // The new draft opens.
    expect(find.text('Dispatch draft'), findsOneWidget);
    expect(find.textContaining('Station road'), findsOneWidget);
    expect(data.dispatches['d3']!['status'], 'DRAFT');
  });

  testWidgets('confirms a draft after a preview of the stock, refusing short stock first', (tester) async {
    final (h, data) = await openAt(tester, '/f/dispatches');
    await openDispatch(tester, 'Drafts');
    expect(find.text('For order SO-000001'), findsOneWidget);

    data.refuseNext = (409, 'INSUFFICIENT_STOCK');
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm this dispatch?'), findsOneWidget);
    expect(find.text('In stock 30 PCS, after 6 PCS'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('stock'), findsWidgets);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm').last);
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/dispatches/d1/confirm')), {'version': 0});
    expect(find.text('Dispatch DSP-000002 confirmed'), findsOneWidget);
    expect(find.textContaining('With customer 24 PCS'), findsOneWidget);
  });

  testWidgets("edits an order's draft without adding products", (tester) async {
    final (h, _) = await openAt(tester, '/f/dispatches');
    await openDispatch(tester, 'Drafts');
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit dispatch draft'), findsOneWidget);
    expect(find.text('Add product'), findsNothing);

    await enter(tester, 'Quantity', '1');
    await enter(tester, 'Driver name', 'Ramesh');
    await tapVisible(tester, find.text('Save draft'));
    final body = requestBody(h.backend.lastRequest('PATCH', '/v1/dispatches/d1'));
    expect(body['version'], 0);
    expect(body['driverName'], 'Ramesh');
    expect(body.containsKey('customerId'), isFalse);
    final line = (body['lines']! as List<Object?>).single! as Map<String, Object?>;
    expect((line['orderLineId'], line['quantity']), ('o1-l1', '1'));
    expect(find.text('Edit dispatch draft'), findsNothing);
    expect(find.text('1 BOX'), findsOneWidget);
  });

  Map<String, Object?> sentLine(AppHarness h) =>
      (requestBody(h.backend.lastRequest('PATCH', '/v1/dispatches/d1'))['lines']! as List<Object?>).single!
          as Map<String, Object?>;

  Future<void> openEditor(WidgetTester tester) async {
    await openDispatch(tester, 'Drafts');
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
  }

  testWidgets('editing other details keeps the batches chosen on the draft', (tester) async {
    final data = FakeDispatches()
      ..setBatches('d1', [
        FakeDispatches.batch('B-099', '6', picked: true),
        FakeDispatches.batch('B-101', '18', picked: true),
      ]);
    final (h, _) = await openAt(tester, '/f/dispatches', data: data);
    await openEditor(tester);
    await enter(tester, 'Driver name', 'Ramesh');
    await tapVisible(tester, find.text('Save draft'));
    expect(sentLine(h)['batches'], [
      {'batchNumber': 'B-099', 'quantity': '0.5'},
      {'batchNumber': 'B-101', 'quantity': '1.5'},
    ]);
  });

  testWidgets('batches only suggested by the server are not sent as chosen', (tester) async {
    final data = FakeDispatches()..setBatches('d1', [FakeDispatches.batch('B-099', '24')]);
    final (h, _) = await openAt(tester, '/f/dispatches', data: data);
    await openEditor(tester);
    await reveal(tester, find.text('Soonest expiry first'));
    await tapVisible(tester, find.text('Save draft'));
    expect(sentLine(h)['batches'], isNull);
  });

  testWidgets('splits a line over batches that must add up', (tester) async {
    final data = FakeDispatches()..setBatches('d1', [FakeDispatches.batch('B-099', '24')]);
    final (h, _) = await openAt(tester, '/f/dispatches', data: data);
    await openEditor(tester);
    await tapVisible(tester, find.text('Soonest expiry first'));
    expect(find.textContaining('In stock 6 PCS'), findsOneWidget);
    expect(find.text('Batch B-200'), findsNothing); // none in this godown

    await enter(tester, 'Batch B-099', '1');
    await tester.pumpAndSettle();
    expect(find.text('Only 6 PCS in stock now'), findsOneWidget);
    await tester.tap(find.text('Use these batches'));
    await tester.pumpAndSettle();
    expect(find.text("The batches must add up to the line's quantity."), findsOneWidget);
    await enter(tester, 'Batch B-099', '0.5');
    await enter(tester, 'Batch B-101', '1.5');
    await tester.pumpAndSettle();
    expect(find.text('2 BOX of 2 BOX'), findsOneWidget);
    await tester.tap(find.text('Use these batches'));
    await tester.pumpAndSettle();
    await reveal(tester, find.text('B-099: 0.5 BOX, B-101: 1.5 BOX'));

    // Another quantity no longer matches the split.
    await enter(tester, 'Quantity', '3');
    await tapVisible(tester, find.text('Save draft'));
    expect(h.backend.requests.where((r) => r.method == 'PATCH'), isEmpty);
    await enter(tester, 'Quantity', '2');
    await tapVisible(tester, find.text('Save draft'));
    expect(sentLine(h)['batches'], [
      {'batchNumber': 'B-099', 'quantity': '0.5'},
      {'batchNumber': 'B-101', 'quantity': '1.5'},
    ]);
  });

  testWidgets('batches cannot be chosen offline', (tester) async {
    final data = FakeDispatches()..setBatches('d1', [FakeDispatches.batch('B-099', '24')]);
    final (h, _) = await openAt(tester, '/f/dispatches', data: data);
    await openEditor(tester);
    h.container.read(connectionStatusProvider.notifier).unreachable();
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Soonest expiry first'));
    expect(find.textContaining('Choosing batches needs internet.'), findsOneWidget);
    expect(find.text('Use these batches'), findsNothing);
  });

  testWidgets('a single chosen batch follows the quantity', (tester) async {
    final data = FakeDispatches()..setBatches('d1', [FakeDispatches.batch('B-101', '24', picked: true)]);
    final (h, _) = await openAt(tester, '/f/dispatches', data: data);
    await openEditor(tester);
    await enter(tester, 'Quantity', '1');
    await tapVisible(tester, find.text('Save draft'));
    expect(sentLine(h)['batches'], [
      {'batchNumber': 'B-101', 'quantity': '1'},
    ]);
  });

  testWidgets('expiry warnings show on the draft and when confirming, without blocking', (tester) async {
    final data = FakeDispatches()
      ..setBatches('d1', [
        FakeDispatches.batch('B-090', '6', expiry: '2026-12-01', picked: true),
        FakeDispatches.batch('B-099', '18', expiry: '2026-12-10', picked: true),
      ]);
    data.dispatches['d1']!['warnings'] = [
      {'line': 1, 'batchId': 'id-B-090', 'daysToExpiry': -5, 'code': 'BATCH_EXPIRED'},
      {'line': 1, 'batchId': 'id-B-099', 'daysToExpiry': 4, 'code': 'BATCH_NEAR_EXPIRY'},
    ];
    final (h, _) = await openAt(tester, '/f/dispatches', data: data);
    await openDispatch(tester, 'Drafts');
    expect(find.textContaining('Some batches have expired'), findsOneWidget);

    data.refuseNext = (409, 'INSUFFICIENT_STOCK');
    for (final refused in [true, false]) {
      await tester.tap(find.text('Confirm'));
      await tester.pumpAndSettle();
      final dialog = find.byType(AlertDialog);
      expect(find.descendant(of: dialog, matching: find.textContaining('· Expired')), findsOneWidget);
      expect(find.descendant(of: dialog, matching: find.textContaining('Expires in 4 days')), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Confirm').last);
      await tester.pumpAndSettle();
      if (refused) {
        expect(find.textContaining('A chosen batch does not have enough stock'), findsOneWidget);
        await tester.tap(find.text('OK'));
        await tester.pumpAndSettle();
      }
    }
    expect(h.backend.requests.where((r) => r.path.endsWith('/confirm')), hasLength(2));
    expect(find.text('Dispatch DSP-000002 confirmed'), findsOneWidget);
  });

  testWidgets('goods sent before batches were tracked explain why they cannot be reversed', (tester) async {
    final (_, data) = await openAt(tester, '/f/dispatches');
    await openDispatch(tester, 'Dispatched');
    await tester.tap(find.text('Reverse'));
    await tester.pumpAndSettle();
    await choose(tester, find.text('Reason'), 'Wrong quantity');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Reverse'));
    data.refuseNext = (409, 'CONFLICT');
    await tester.tap(find.widgetWithText(FilledButton, 'Reverse').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('before their product tracked batches'), findsOneWidget);
  });

  testWidgets('a return shows its batches before and after inspection', (tester) async {
    final data = FakeDispatches();
    data.returns['r1'] = {
      'id': 'r1',
      'number': 'RET-000001',
      'status': 'RECEIVED',
      'version': 0,
      'customer': {'id': 'c1', 'name': 'Ravi Stores'},
      'creditNoteDecision': 'PENDING',
      'receivedAt': '2026-12-06T10:00:00Z',
      'lines': <Map<String, Object?>>[
        {
          'id': 'r1-l1',
          'productId': 'p1',
          'productName': 'Lux soap',
          'quantity': '1',
          'unit': 'BOX',
          'unitFactor': '12',
          'baseUnit': 'PCS',
          'baseQuantity': '12',
          'batches': [
            {
              'batchId': 'id-B-090',
              'batchNumber': 'B-090',
              'expiryDate': '2026-12-01',
              'baseQuantity': '5',
              'restockedQuantity': '5',
            },
            {
              'batchId': 'id-B-101',
              'batchNumber': 'B-101',
              'expiryDate': '2027-06-30',
              'baseQuantity': '7',
              'restockedQuantity': '7',
            },
          ],
        },
      ],
    };
    await openAt(tester, '/f/returns', data: data);
    await tester.tap(find.text('Ravi Stores').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Inspect'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Batch B-090: 5 PCS'), findsOneWidget);
    expect(find.textContaining('· Expired'), findsOneWidget);
    expect(find.text('Goes back into the batches in the order shown.'), findsOneWidget);
    await tapVisible(tester, find.text('Save inspection'));
    await tester.tap(find.widgetWithText(FilledButton, 'Save inspection').last);
    await tester.pumpAndSettle();
    await reveal(tester, find.textContaining('Back in stock 7 PCS'));
  });

  testWidgets('cancels a draft with a reason, Other needing a note', (tester) async {
    final (h, _) = await openAt(tester, '/f/dispatches');
    await openDispatch(tester, 'Drafts');
    await tester.tap(find.widgetWithText(TextButton, 'Cancel'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reason'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Other').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Cancel'));
    await tester.pumpAndSettle();
    expect(find.text('Say what happened.'), findsOneWidget);

    await tester.enterText(find.widgetWithText(TextField, 'Note (needed for Other)'), 'Customer will collect');
    await tester.tap(find.widgetWithText(FilledButton, 'Cancel'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/dispatches/d1/cancel')), {
      'reason': 'OTHER',
      'note': 'Customer will collect',
    });
    expect(find.text('Dispatch draft cancelled'), findsOneWidget);
    expect(find.text('Cancelled'), findsWidgets);
  });

  testWidgets('reverses everything still with the customer within the window', (tester) async {
    final (h, _) = await openAt(tester, '/f/dispatches');
    await openDispatch(tester, 'Dispatched');
    expect(find.text('Can be reversed until Dec 9, 2026'), findsOneWidget);
    await reveal(tester, find.text('Created · Dec 5, 2026'));

    await tester.tap(find.text('Reverse'));
    await tester.pumpAndSettle();
    expect(find.text('Everything still with the customer'), findsOneWidget);
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Reverse'));
    expect(find.text('Choose a reason.'), findsOneWidget);

    await choose(tester, find.text('Reason'), 'Wrong quantity');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Reverse'));
    expect(find.text("This can't be undone."), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Reverse').last);
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/dispatches/d2/reverse')), {
      'reason': 'WRONG_QUANTITY',
      'note': null,
      'lines': null,
    });
    expect(find.text('Dispatch reversed'), findsOneWidget);
    expect(find.text('Wrong quantity'), findsOneWidget);
  });

  testWidgets('after the window only a return can be recorded', (tester) async {
    final data = FakeDispatches();
    data.dispatches['d2']!['reversibleUntil'] = '2026-12-05T00:00:00Z';
    await openAt(tester, '/f/dispatches', data: data);
    await openDispatch(tester, 'Dispatched');
    expect(find.text('The time to reverse this dispatch has passed. Record a return instead.'), findsOneWidget);
    expect(find.text('Reverse'), findsNothing);
    expect(find.text('Record return'), findsOneWidget);
  });

  testWidgets('records a return and inspects it, writing off the rest with a reason', (tester) async {
    final (h, _) = await openAt(tester, '/f/dispatches');
    await openDispatch(tester, 'Dispatched');
    await tester.tap(find.text('Record return'));
    await tester.pumpAndSettle();
    expect(find.text('With customer: 36 PCS'), findsOneWidget);

    await enter(tester, 'Lux soap', '4');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Record return'));
    expect(find.text('More than the customer has'), findsOneWidget);
    await enter(tester, 'Lux soap', '1');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Record return'));
    expect(requestBody(h.backend.lastRequest('POST', '/v1/returns')), {
      'id': null, // the server picks the id; app-chosen ids come with offline sync
      'dispatchId': 'd2',
      'lines': [
        {'dispatchLineId': 'dl2', 'quantity': '1'},
      ],
      'note': null,
      'creditNoteDecision': 'PENDING',
    });

    // The return opens, ready to inspect.
    expect(find.text('RET-000001'), findsOneWidget);
    expect(find.text('To inspect'), findsWidgets);
    await tester.pump(const Duration(seconds: 5));
    await tester.tap(find.text('Inspect'));
    await tester.pumpAndSettle();
    await enter(tester, 'Back to stock', '0.5');
    await tapVisible(tester, find.text('Save inspection'));
    expect(find.text('Choose why the rest is written off.'), findsOneWidget);
    await choose(tester, find.text('Why the rest is written off'), 'Other');
    await tapVisible(tester, find.text('Save inspection'));
    expect(find.text('Say what happened.'), findsOneWidget);
    await enter(tester, 'Inspection note (needed for Other)', 'Seal broken');
    await choose(tester, find.widgetWithText(DropdownButtonFormField<String>, 'Credit note'), 'Needed');
    await tapVisible(tester, find.text('Save inspection'));
    expect(find.text("Once saved, this can't be changed."), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Save inspection').last);
    await tester.pumpAndSettle();

    final body = requestBody(h.backend.lastRequest('POST', '/v1/returns/r1/inspect'));
    expect(body['version'], 0);
    expect(body['creditNoteDecision'], 'REQUIRED');
    expect(body['note'], 'Seal broken');
    expect(body['lines'], [
      {'returnLineId': 'r1-l1', 'restockQuantity': '0.5', 'writeOffReason': 'OTHER'},
    ]);
    expect(find.text('Return inspected'), findsOneWidget);
    expect(find.textContaining('Back in stock 6 PCS · Written off 6 PCS'), findsOneWidget);
    expect(find.text('Inspect'), findsNothing);
  });

  testWidgets('returns to inspect come first; a return is recorded by picking a dispatch', (tester) async {
    final (h, _) = await openAt(tester, '/f/returns');
    expect(h.backend.lastRequest('GET', '/v1/returns').queryParameters['status'], ['RECEIVED']);
    expect(find.text('No returns here.'), findsOneWidget);

    await tester.tap(find.text('Record return'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/dispatches').queryParameters['status'], ['CONFIRMED']);
    await tester.tap(find.text('Ravi Stores').last);
    await tester.pumpAndSettle();
    await enter(tester, 'Lux soap', '1');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Record return'));
    expect(find.text('RET-000001'), findsOneWidget);

    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('RET-000001 · Dispatch DSP-000001 · Dec 6, 2026'), findsOneWidget);
  });

  testWidgets("an order's dispatch opens from the order", (tester) async {
    final data = FakeDispatches();
    final (_, _) = await openAt(tester, '/f/orders', data: data);
    data.orders.orders['o1']!['dispatches'] = [
      {'id': 'd1', 'status': 'DRAFT', 'createdAt': '2026-12-05T10:00:00Z'},
    ];
    await tester.tap(find.text('Ravi Stores').first);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Dispatch draft'));
    expect(find.text('For order SO-000001'), findsOneWidget);
  });

  testWidgets('the owner sets the reversal window', (tester) async {
    final (h, _) = await openAt(tester, '/settings');
    await reveal(tester, find.text('Reversal window'));
    expect(find.text('No limit'), findsOneWidget);
    await tester.tap(find.text('Reversal window'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, '4000');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Enter 0 to 3650 days, or leave empty.'), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, '7');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('PUT', '/v1/dispatch-settings')), {'reversalWindowDays': 7});
    expect(find.text('7 days'), findsOneWidget);
  });

  testWidgets('the owner sets the expiry warning days, which cannot be empty', (tester) async {
    final (h, _) = await openAt(tester, '/settings');
    await reveal(tester, find.text('Expiry warning'));
    expect(find.text('30 days before'), findsOneWidget);
    await tester.tap(find.text('Expiry warning'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, '');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Enter 0 to 3650 days.'), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, '45');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('PUT', '/v1/dispatch-settings')), {'nearExpiryDays': 45});
    expect(find.text('45 days before'), findsOneWidget);
  });
}
