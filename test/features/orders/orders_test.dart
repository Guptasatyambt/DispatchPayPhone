import 'package:decimal/decimal.dart';
import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/features/orders/presentation/order_editor_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';

/// The order, customer, product and godown endpoints of one business, in memory.
class FakeOrders {
  final godowns = [
    {'id': 'g1', 'name': 'Main godown', 'version': 0},
    {'id': 'g2', 'name': 'Station road', 'version': 0},
  ];

  final products = {
    'p1': {'id': 'p1', 'sku': 'LUX-100', 'name': 'Lux soap', 'baseUnit': 'PCS', 'status': 'ACTIVE', 'price': 2800},
    'p2': {'id': 'p2', 'sku': 'NOPRICE', 'name': 'Loose dal', 'baseUnit': 'KG', 'status': 'ACTIVE'},
  };

  final orders = <String, Map<String, Object?>>{};

  /// When set, the next order command is refused with this status and code.
  (int, String)? refuseNext;

  FakeOrders() {
    orders['o1'] = _view(
      id: 'o1',
      status: 'CONFIRMED',
      number: 'SO-000001',
      version: 2,
      body: {
        'customerId': 'c1',
        'godownId': 'g1',
        'requestedDate': '2026-12-10',
        'lines': [
          {
            'productId': 'p1',
            'quantity': '3',
            'unit': 'BOX',
            'unitPrice': 30000,
            'discountPercent': '10',
            'taxRate': '18',
          },
        ],
        'charges': [
          {'label': 'Freight', 'amount': 5000},
        ],
      },
    );
  }

  /// Adds a draft (3 BOX of Lux soap at ₹300, 10 % off, 18 % tax, ₹50 freight
  /// unless [lines] says otherwise) and returns its id.
  String addDraft({List<Map<String, Object?>>? lines}) {
    final id = 'o${orders.length + 1}';
    orders[id] = _view(
      id: id,
      status: 'DRAFT',
      version: 0,
      body: {
        'customerId': 'c1',
        'godownId': 'g1',
        'requestedDate': '2026-12-11',
        'lines':
            lines ??
            [
              {
                'productId': 'p1',
                'quantity': '3',
                'unit': 'BOX',
                'unitPrice': 30000,
                'discountPercent': '10',
                'taxRate': '18',
              },
            ],
        'charges': [
          {'label': 'Freight', 'amount': 5000},
        ],
      },
    );
    return id;
  }

  static Decimal? _dec(Object? v) => v == null ? null : Decimal.parse(v as String);

  Map<String, Object?> _view({
    required String id,
    required String status,
    String? number,
    required int version,
    required Map<String, Object?> body,
  }) {
    var sum = 0;
    var unknown = false;
    final lines = <Map<String, Object?>>[];
    for (final (i, raw) in (body['lines']! as List<Object?>).indexed) {
      final l = raw! as Map<String, Object?>;
      final product = products[l['productId']]!;
      final unit = l['unit'] as String? ?? product['baseUnit']! as String;
      final factor = unit == 'BOX' ? 12 : 1;
      final listPrice = product['price'] as int?;
      final price = l['unitPrice'] as int? ?? (listPrice == null ? null : listPrice * factor);
      final quantity = Decimal.parse(l['quantity']! as String);
      final total = estimateLineTotal(
        unitPrice: price,
        quantity: quantity,
        discountPercent: _dec(l['discountPercent']),
        taxRate: _dec(l['taxRate']),
      );
      if (total == null) unknown = true;
      sum += total ?? 0;
      final base = (quantity * Decimal.fromInt(factor)).toString();
      lines.add({
        'id': '$id-l${i + 1}',
        'line': i + 1,
        'productId': l['productId'],
        'sku': product['sku'],
        'productName': product['name'],
        'quantity': l['quantity'],
        'unit': unit,
        'unitFactor': '$factor',
        'baseUnit': product['baseUnit'],
        'baseQuantity': base,
        'unitPrice': l['unitPrice'],
        'effectiveUnitPrice': price,
        'discountPercent': l['discountPercent'],
        'taxRate': l['taxRate'],
        'total': total,
        'dispatchedQuantity': '0',
        'cancelledQuantity': '0',
        'remainingQuantity': base,
      });
    }
    var charges = 0;
    for (final c in (body['charges'] as List<Object?>? ?? const [])) {
      charges += (c! as Map<String, Object?>)['amount']! as int;
    }
    return {
      'id': id,
      'number': number,
      'status': status,
      'version': version,
      'revision': status == 'DRAFT' ? 0 : 1,
      'customer': {'id': body['customerId'], 'name': 'Ravi Stores'},
      'godownId': body['godownId'],
      'godownName': godowns.firstWhere((g) => g['id'] == body['godownId'])['name'],
      'requestedDate': body['requestedDate'],
      'promisedDate': body['promisedDate'],
      'note': body['note'],
      'lines': lines,
      'charges': body['charges'] ?? <Object?>[],
      'totals': unknown ? null : {'amount': sum, 'discount': 0, 'tax': 0, 'charges': charges, 'total': sum + charges},
      'cancellations': <Object?>[],
      'dispatches': <Object?>[],
      '_body': body,
    };
  }

  Map<String, Object?> _public(Map<String, Object?> view) => {...view}..remove('_body');

  Map<String, Object?> _summary(Map<String, Object?> view) => {
    for (final k in ['id', 'number', 'status', 'customer', 'godownId', 'godownName', 'requestedDate', 'version'])
      k: view[k],
    'total': (view['totals'] as Map<String, Object?>?)?['total'],
    'lineCount': (view['lines']! as List<Object?>).length,
  };

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    switch ((o.method, o.path)) {
      case ('GET', '/v1/godowns'):
        return FakeResponse(200, {'items': godowns, 'page': 0, 'size': 30, 'totalElements': 2, 'totalPages': 1});
      case ('GET', '/v1/products'):
        final items = products.values.toList();
        return FakeResponse(200, {'items': items, 'page': 0, 'size': 30, 'totalElements': 2, 'totalPages': 1});
      case ('GET', '/v1/customers'):
        return const FakeResponse(200, {
          'items': [
            {'id': 'c1', 'username': 'ravi', 'name': 'Ravi Stores'},
          ],
          'page': 0,
          'size': 30,
          'totalElements': 1,
          'totalPages': 1,
        });
      case ('GET', '/v1/orders'):
        final status = o.queryParameters['status'] as List<Object?>?;
        final wanted = status == null ? null : (status.single! as String).split(',');
        return FakeResponse(200, {
          'items': [
            for (final v in orders.values.toList().reversed)
              if (wanted == null || wanted.contains(v['status'])) _summary(v),
          ],
          'nextCursor': null,
        });
      case ('POST', '/v1/orders'):
        final id = 'o${orders.length + 1}';
        orders[id] = _view(id: id, status: 'DRAFT', version: 0, body: requestBody(o));
        return FakeResponse(201, _public(orders[id]!));
    }
    if (segments.length >= 3 && segments[1] == 'products' && o.method == 'GET') {
      final product = products[segments[2]]!;
      return FakeResponse(200, {
        ...product,
        'conversions': [
          if (product['id'] == 'p1') {'unit': 'BOX', 'factor': '12'},
        ],
        'aliases': <Object?>[],
        'version': 1,
      });
    }
    if (segments.length < 3 || segments[1] != 'orders') return null;
    final order = orders[segments[2]]!;
    final action = segments.length > 3 ? segments[3] : null;
    if (o.method != 'GET') {
      final refusal = refuseNext;
      if (refusal != null) {
        refuseNext = null;
        return FakeResponse(refusal.$1, problem(refusal.$1, refusal.$2));
      }
    }
    final body = order['_body']! as Map<String, Object?>;
    final version = order['version']! as int;
    switch ((o.method, action)) {
      case ('GET', null):
        return FakeResponse(200, _public(order));
      case ('PATCH', null):
        final changes = {...requestBody(o)}..remove('version');
        final next = _view(
          id: order['id']! as String,
          status: order['status']! as String,
          number: order['number'] as String?,
          version: version + 1,
          body: {...body, ...changes},
        );
        orders[order['id']! as String] = next;
        return FakeResponse(200, _public(next));
      case ('POST', 'confirm'):
        final next = _view(
          id: order['id']! as String,
          status: 'CONFIRMED',
          number: 'SO-000002',
          version: version + 1,
          body: body,
        );
        orders[order['id']! as String] = next;
        return FakeResponse(200, _public(next));
      case ('POST', 'cancel'):
        order['cancellations'] = [
          {'id': 'x1', 'reason': requestBody(o)['reason'], 'cancelledAt': '2026-12-10T10:00:00Z', 'lines': <Object?>[]},
        ];
        if (requestBody(o)['lines'] == null) order['status'] = 'CANCELLED';
        return FakeResponse(200, _public(order));
      case ('POST', 'dispatch-drafts'):
        order['dispatches'] = [
          {'id': 'd1', 'status': 'DRAFT', 'createdAt': '2026-12-10T10:00:00Z'},
        ];
        return FakeResponse(201, {'id': 'd1', 'status': 'DRAFT', 'orderId': order['id']});
    }
    return null;
  }
}

Future<(AppHarness, FakeOrders)> openOrders(WidgetTester tester, {FakeOrders? data}) async {
  data ??= FakeOrders();
  final backend = FakeBackend()..onRequest = data.handle;
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  h.container.read(routerProvider).go('/f/orders');
  await tester.pumpAndSettle();
  return (h, data);
}

Future<void> reveal(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 100, scrollable: find.byType(Scrollable).first);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
}

Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await reveal(tester, finder);
  await tester.tap(finder);
  await tester.pumpAndSettle();
}

Future<void> choose(WidgetTester tester, Finder field, String option) async {
  await tapVisible(tester, field);
  await tester.tap(find.text(option).last);
  await tester.pumpAndSettle();
}

Future<void> enter(WidgetTester tester, String label, String text) async {
  final field = find.widgetWithText(TextField, label).last;
  await reveal(tester, field);
  await tester.enterText(field, text);
  await tester.pump();
}

/// Opens the order [title] (its number or customer) from the list under [filter].
Future<void> openOrder(WidgetTester tester, String filter) async {
  await tester.tap(find.widgetWithText(ChoiceChip, filter));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Ravi Stores').first);
  await tester.pumpAndSettle();
}

void main() {
  test('the estimate works the totals out as the backend does', () {
    // Figures from the live backend: 2 BOX at ₹336, 10 % off, 18 % tax.
    expect(
      estimateLineTotal(
        unitPrice: 33600,
        quantity: Decimal.fromInt(2),
        discountPercent: Decimal.fromInt(10),
        taxRate: Decimal.fromInt(18),
      ),
      71366,
    );
    expect(
      estimateLineTotal(
        unitPrice: 30000,
        quantity: Decimal.parse('2.5'),
        discountPercent: Decimal.fromInt(10),
        taxRate: Decimal.fromInt(18),
      ),
      79650,
    );
    expect(estimateLineTotal(unitPrice: null, quantity: Decimal.one), isNull);
    expect(tryParsePercent('18'), Decimal.fromInt(18));
    expect(tryParsePercent('100.5'), isNull);
  });

  testWidgets('lists the orders to deliver first, and drafts on their own', (tester) async {
    final (h, data) = await openOrders(tester);
    expect(h.backend.lastRequest('GET', '/v1/orders').queryParameters['status'], ['CONFIRMED,PARTIALLY_DISPATCHED']);
    expect(find.text('Ravi Stores'), findsOneWidget);
    expect(find.text('SO-000001 · Main godown · Dec 10, 2026'), findsOneWidget);
    expect(find.text('Confirmed'), findsWidgets);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Drafts'));
    await tester.pumpAndSettle();
    expect(find.text('No orders here.'), findsOneWidget);

    await tester.enterText(find.byType(TextField).first, 'SO-0');
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/orders').queryParameters['q'], 'SO-0');
    expect(data.orders, hasLength(1));
  });

  testWidgets('writes a draft with a unit, discount, tax and a charge', (tester) async {
    final (h, data) = await openOrders(tester);
    await tester.tap(find.text('New order'));
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('Save draft'));
    expect(find.text('Choose a customer.'), findsOneWidget);
    expect(find.text('Choose a godown.'), findsOneWidget);
    expect(find.text('Add at least one product.'), findsOneWidget);
    expect(h.backend.requests.where((r) => r.method == 'POST' && r.path == '/v1/orders'), isEmpty);

    await tapVisible(tester, find.text('Choose a customer'));
    await tester.tap(find.text('Ravi Stores').last);
    await tester.pumpAndSettle();
    await choose(tester, find.text('Dispatch from'), 'Station road');
    await tapVisible(tester, find.text('Add product'));
    await tester.tap(find.text('Lux soap').last);
    await tester.pumpAndSettle();

    await enter(tester, 'Quantity', '2');
    await choose(tester, find.text('PCS').last, 'BOX');
    expect(find.text('Leave empty to use the product price, ₹336.00'), findsOneWidget);
    await enter(tester, 'Discount', '10');
    await enter(tester, 'Tax', '18');
    await tapVisible(tester, find.text('Add charge'));
    await enter(tester, 'Charge', 'Freight');
    await enter(tester, 'Amount', '50');
    await reveal(tester, find.text('Estimated total'));
    expect(find.text('₹763.66'), findsOneWidget);

    await tapVisible(tester, find.text('Save draft'));
    final request = h.backend.lastRequest('POST', '/v1/orders');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(requestBody(request), {
      'id': null, // the server picks the id; app-chosen ids come with offline sync
      'customerId': 'c1',
      'godownId': 'g2',
      'lines': [
        {
          'productId': 'p1',
          'quantity': '2',
          'discountPercent': '10',
          'taxRate': '18',
          'unit': 'BOX',
          'unitPrice': null,
        },
      ],
      'charges': [
        {'amount': 5000, 'label': 'Freight'},
      ],
      'note': null,
      'promisedDate': null,
      'requestedDate': '2026-12-06',
    });

    // The new draft opens, with the backend's figures.
    expect(find.text('Draft order'), findsOneWidget);
    expect(find.textContaining('Station road'), findsOneWidget);
    await reveal(tester, find.text('Total'));
    expect(find.text('₹763.66'), findsOneWidget);
    expect(data.orders['o2']!['status'], 'DRAFT');
  });

  testWidgets('confirms a draft, refusing over the credit limit first', (tester) async {
    final data = FakeOrders()..addDraft();
    final (h, _) = await openOrders(tester, data: data);
    await openOrder(tester, 'Drafts');
    expect(find.text('Draft order'), findsOneWidget);

    data.refuseNext = (409, 'CREDIT_LIMIT_EXCEEDED');
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('Confirm this order?'), findsOneWidget);
    expect(find.textContaining('Ravi Stores will owe ₹1,005.80'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm').last);
    await tester.pumpAndSettle();
    expect(find.text("This would exceed the customer's credit limit."), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Confirm').last);
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/orders/o2/confirm')), {'version': 0});
    expect(find.text('Order SO-000002 confirmed'), findsOneWidget);
    expect(find.text('SO-000002'), findsOneWidget);
    expect(find.textContaining('Sent 0 PCS · Cancelled 0 PCS · Left 36 PCS'), findsOneWidget);
  });

  testWidgets('a draft with a product without a price cannot be confirmed yet', (tester) async {
    final data = FakeOrders()
      ..addDraft(
        lines: [
          {'productId': 'p2', 'quantity': '5'},
        ],
      );
    final (h, _) = await openOrders(tester, data: data);
    await openOrder(tester, 'Drafts');
    await reveal(tester, find.text('No price'));
    expect(find.text('No price'), findsOneWidget);
    await reveal(tester, find.text('The total shows once every product has a price.'));
    expect(find.text('The total shows once every product has a price.'), findsOneWidget);
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.text('Set a price for: Loose dal. Edit the draft to add it.'), findsOneWidget);
    expect(h.backend.requests.where((r) => r.path.endsWith('/confirm')), isEmpty);
  });

  testWidgets('a charge can be per unit of goods, counting each line in its own unit', (tester) async {
    final data = FakeOrders()
      ..addDraft(
        lines: [
          {'productId': 'p1', 'quantity': '3', 'unit': 'BOX', 'unitPrice': 30000},
          {'productId': 'p2', 'quantity': '20', 'unitPrice': 9000},
        ],
      );
    final (h, _) = await openOrders(tester, data: data);
    await openOrder(tester, 'Drafts');
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();

    // The draft has a ₹50 freight on the total; make it ₹5 per unit.
    await tapVisible(tester, find.text('Per unit'));
    await enter(tester, 'Rate per unit', '5');
    await reveal(tester, find.text('= ₹115.00 for 3 BOX + 20 KG'));

    await tapVisible(tester, find.text('Save draft'));
    final request = requestBody(h.backend.lastRequest('PATCH', '/v1/orders/o2'));
    expect(request['charges'], [
      {'label': 'Freight · ₹5.00/unit', 'amount': 11500},
    ]);
    await reveal(tester, find.text('Freight · ₹5.00/unit'));

    // Editing again shows the rate, not the amount.
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    await reveal(tester, find.text('= ₹115.00 for 3 BOX + 20 KG'));
    expect(find.widgetWithText(TextField, 'Freight'), findsOneWidget);
  });

  testWidgets('edits a draft, and a conflicting edit reloads it', (tester) async {
    final data = FakeOrders()..addDraft();
    final (h, _) = await openOrders(tester, data: data);
    await openOrder(tester, 'Drafts');
    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    expect(find.text('Edit draft'), findsOneWidget);
    expect(find.text('Ravi Stores'), findsOneWidget);

    await enter(tester, 'Quantity', '4');
    await tapVisible(tester, find.text('Save draft'));
    final request = requestBody(h.backend.lastRequest('PATCH', '/v1/orders/o2'));
    expect(request['version'], 0);
    expect(request['lines'], [
      {'productId': 'p1', 'quantity': '4', 'discountPercent': '10', 'taxRate': '18', 'unit': 'BOX', 'unitPrice': 30000},
    ]);
    expect(find.text('Edit draft'), findsNothing);
    expect(find.textContaining('4 BOX'), findsOneWidget);

    await tester.tap(find.text('Edit'));
    await tester.pumpAndSettle();
    data.refuseNext = (409, 'VERSION_CONFLICT');
    await tapVisible(tester, find.text('Save draft'));
    expect(find.text('Someone else changed this record. Review the latest version and try again.'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Edit draft'), findsNothing);
    expect(find.text('Draft order'), findsOneWidget);
  });

  testWidgets('cancels part of a confirmed order with a reason', (tester) async {
    final (h, _) = await openOrders(tester);
    await openOrder(tester, 'To deliver');
    await tester.tap(find.text('Cancel quantities'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Everything that is left'));
    await tester.pumpAndSettle();
    await enter(tester, 'Lux soap', '4');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Cancel'));
    expect(find.text('More than is left'), findsOneWidget);
    expect(find.text('Choose a reason.'), findsOneWidget);

    await enter(tester, 'Lux soap', '0.5');
    await choose(tester, find.text('Reason'), 'Out of stock');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Cancel'));
    expect(find.text("This can't be undone."), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Cancel').last);
    await tester.pumpAndSettle();

    expect(requestBody(h.backend.lastRequest('POST', '/v1/orders/o1/cancel')), {
      'lines': [
        {'orderLineId': 'o1-l1', 'quantity': '0.5'},
      ],
      'note': null,
      'reason': 'OUT_OF_STOCK',
    });
    expect(find.text('Cancelled'), findsWidgets);
    expect(find.text('SO-000001'), findsOneWidget);
  });

  testWidgets('drafts a dispatch of everything left', (tester) async {
    final (h, _) = await openOrders(tester);
    await openOrder(tester, 'To deliver');
    await tester.tap(find.text('Create dispatch'));
    await tester.pumpAndSettle();
    expect(find.text('3 BOX'), findsOneWidget);
    await enter(tester, 'Note (optional)', 'Morning van');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Create dispatch'));

    final request = h.backend.lastRequest('POST', '/v1/orders/o1/dispatch-drafts');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(requestBody(request), {'lines': null, 'note': 'Morning van'});
    expect(find.text('Dispatch draft created. Confirm it under Dispatches.'), findsOneWidget);
    await reveal(tester, find.text('Dispatch draft'));
    expect(find.text('Dispatch draft'), findsOneWidget);
  });

  testWidgets('only the promise and note change once confirmed', (tester) async {
    final (h, _) = await openOrders(tester);
    await openOrder(tester, 'To deliver');
    expect(find.text('Edit'), findsNothing);
    await tester.tap(find.text('Promise and note'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Note (optional)'), 'Call before coming');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('PATCH', '/v1/orders/o1')), {'note': 'Call before coming', 'version': 2});
    expect(find.text('Call before coming'), findsOneWidget);
  });
}
