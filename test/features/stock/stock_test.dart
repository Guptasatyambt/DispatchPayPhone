import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/features/workers/data/permission_catalog.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';

/// The stock, godown and product endpoints of one business, in memory.
class FakeStock {
  final godowns = [
    {'id': 'g1', 'name': 'Main godown', 'version': 0},
    {'id': 'g2', 'name': 'Station road', 'version': 0},
  ];

  final products = [
    {'id': 'p1', 'sku': 'LUX-100', 'name': 'Lux soap', 'baseUnit': 'PCS', 'status': 'ACTIVE'},
    {'id': 'p2', 'sku': 'SALT-1', 'name': 'Tata salt', 'baseUnit': 'KG', 'status': 'ACTIVE'},
  ];

  final balances = [
    {
      'godownId': 'g1',
      'godownName': 'Main godown',
      'productId': 'p1',
      'sku': 'LUX-100',
      'productName': 'Lux soap',
      'baseUnit': 'PCS',
      'productStatus': 'ACTIVE',
      'quantity': '24',
    },
    {
      'godownId': 'g2',
      'godownName': 'Station road',
      'productId': 'p2',
      'sku': 'SALT-1',
      'productName': 'Tata salt',
      'baseUnit': 'KG',
      'productStatus': 'ACTIVE',
      'quantity': '0',
    },
  ];

  /// When set, the next posting is refused with this error code.
  String? refuseNext;

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    switch ((o.method, o.path)) {
      case ('GET', '/v1/godowns'):
        return FakeResponse(200, {'items': godowns, 'page': 0, 'size': 30, 'totalElements': 2, 'totalPages': 1});
      case ('GET', '/v1/products'):
        return FakeResponse(200, {'items': products, 'page': 0, 'size': 30, 'totalElements': 2, 'totalPages': 1});
      case ('GET', '/v1/stock/balances'):
        final q = o.queryParameters;
        final items = balances
            .where((b) => q['godownId'] == null || b['godownId'] == q['godownId'])
            .where((b) => q['productId'] == null || b['productId'] == q['productId'])
            .where((b) => q['nonZero'] != true || b['quantity'] != '0')
            .toList();
        return FakeResponse(200, {
          'items': items,
          'page': 0,
          'size': 50,
          'totalElements': items.length,
          'totalPages': 1,
        });
      case ('GET', '/v1/stock/movements'):
        return const FakeResponse(200, {
          'items': [
            {
              'id': 'mv2',
              'godownId': 'g1',
              'productId': 'p1',
              'sku': 'LUX-100',
              'type': 'ADJUSTMENT',
              'reason': 'DAMAGE',
              'quantity': '-6',
              'baseUnit': 'PCS',
              'enteredQuantity': '-6',
              'enteredUnit': 'PCS',
              'balanceAfter': '24',
              'postedAt': '2026-12-08T10:00:00Z',
              'note': 'Rain leak',
            },
            {
              'id': 'mv1',
              'godownId': 'g1',
              'productId': 'p1',
              'sku': 'LUX-100',
              'type': 'INWARD',
              'reference': 'B-12',
              'quantity': '30',
              'baseUnit': 'PCS',
              'enteredQuantity': '2.5',
              'enteredUnit': 'BOX',
              'unitFactor': '12',
              'balanceAfter': '30',
              'postedAt': '2026-12-07T10:00:00Z',
            },
          ],
          'nextCursor': null,
        });
      case ('POST', '/v1/stock/inwards') || ('POST', '/v1/stock/adjustments'):
        final refusal = refuseNext;
        if (refusal != null) {
          refuseNext = null;
          return FakeResponse(409, problem(409, refusal));
        }
        final body = requestBody(o);
        final lines = body['lines']! as List<Object?>;
        return FakeResponse(201, {
          'id': 'd1',
          'godownId': body['godownId'],
          'type': o.path.endsWith('inwards') ? body['source'] : 'ADJUSTMENT',
          'lines': [
            for (final (i, l as Map<String, Object?>) in lines.indexed)
              {
                'line': i + 1,
                'productId': l['productId'],
                'sku': l['productId'] == 'p1' ? 'LUX-100' : 'SALT-1',
                'baseUnit': l['productId'] == 'p1' ? 'PCS' : 'KG',
                'quantity': l['quantity'],
                'balanceAfter': '48',
              },
          ],
        });
    }
    if (o.method == 'GET' && segments.length == 3 && segments[1] == 'products') {
      final product = products.firstWhere((p) => p['id'] == segments[2]);
      return FakeResponse(200, {
        ...product,
        'conversions': [
          if (product['id'] == 'p1') {'unit': 'BOX', 'factor': '12'},
        ],
        'aliases': <Object?>[],
        'version': 1,
      });
    }
    return null;
  }
}

Future<(AppHarness, FakeStock)> openStock(WidgetTester tester, {FakeBackend? backend, FakeStock? data}) async {
  data ??= FakeStock();
  backend ??= FakeBackend();
  backend.onRequest = data.handle;
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  h.container.read(routerProvider).go('/f/stock');
  await tester.pumpAndSettle();
  return (h, data);
}

Future<void> reveal(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 100, scrollable: find.byType(Scrollable).first);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
}

Future<void> choose(WidgetTester tester, Finder field, String option) async {
  await reveal(tester, field);
  await tester.tap(field);
  await tester.pumpAndSettle();
  await tester.tap(find.text(option).last);
  await tester.pumpAndSettle();
}

Future<void> startDocument(WidgetTester tester, String action) async {
  await tester.tap(find.text('Change stock'));
  await tester.pumpAndSettle();
  await tester.tap(find.text(action).last); // the sheet's, over the shortcut tiles
  await tester.pumpAndSettle();
}

Future<void> addProduct(WidgetTester tester, String name) async {
  await reveal(tester, find.text('Add product'));
  await tester.tap(find.text('Add product'));
  await tester.pumpAndSettle();
  await tester.tap(find.text(name).last);
  await tester.pumpAndSettle();
}

Future<void> review(WidgetTester tester) async {
  await reveal(tester, find.text('Review'));
  await tester.tap(find.text('Review'));
  await tester.pumpAndSettle();
}

void main() {
  test('receiving or adjusting stock also gives seeing stock and products', () {
    expect(toggleGrant({}, 'STOCK_INWARD', granted: true), {'STOCK_INWARD', 'STOCK_READ', 'PRODUCT_READ'});
    expect(toggleGrant({'STOCK_ADJUST', 'STOCK_READ', 'PRODUCT_READ'}, 'PRODUCT_READ', granted: false), {'STOCK_READ'});
  });

  testWidgets('lists balances per godown and filters them', (tester) async {
    final (h, _) = await openStock(tester);
    await reveal(tester, find.text('Lux soap'));
    expect(find.text('24 PCS'), findsOneWidget);
    expect(find.text('LUX-100 · Main godown'), findsOneWidget);
    await reveal(tester, find.text('0 KG'));

    await tester.scrollUntilVisible(find.text('Hide zero stock'), -100, scrollable: find.byType(Scrollable).first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Hide zero stock'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/stock/balances').queryParameters['nonZero'], true);
    expect(find.text('Tata salt'), findsNothing);

    await choose(tester, find.text('All godowns'), 'Main godown');
    expect(h.backend.lastRequest('GET', '/v1/stock/balances').queryParameters['godownId'], 'g1');
    expect(find.text('LUX-100'), findsOneWidget);
  });

  testWidgets("a balance opens that product's history in that godown", (tester) async {
    final (h, _) = await openStock(tester);
    await reveal(tester, find.text('Lux soap'));
    await tester.tap(find.text('Lux soap'));
    await tester.pumpAndSettle();
    final request = h.backend.lastRequest('GET', '/v1/stock/movements');
    expect(request.queryParameters['godownId'], 'g1');
    expect(request.queryParameters['productId'], 'p1');
    expect(find.text('Lux soap · Main godown'), findsOneWidget);
    expect(find.text('-6 PCS'), findsOneWidget);
    expect(find.text('+30 PCS'), findsOneWidget);
    expect(find.text('Balance 24 PCS'), findsOneWidget);
    expect(find.textContaining('Damaged'), findsOneWidget);
    expect(find.textContaining('Rain leak'), findsOneWidget);
    expect(find.textContaining('Ref. B-12 · entered as 2.5 BOX'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Adjusted'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/stock/movements').queryParameters['type'], 'ADJUSTMENT');
  });

  testWidgets('receives stock in another unit after a review', (tester) async {
    final (h, _) = await openStock(tester);
    await startDocument(tester, 'Receive stock');

    // Nothing filled in: every missing part is pointed out, nothing is sent.
    await review(tester);
    expect(find.text('Choose a godown.'), findsOneWidget);
    expect(find.text('Add at least one product.'), findsOneWidget);
    expect(h.backend.requests.where((r) => r.path == '/v1/stock/inwards'), isEmpty);

    await choose(tester, find.text('Godown'), 'Station road');
    await addProduct(tester, 'Lux soap');
    await addProduct(tester, 'Lux soap');
    expect(find.text('This product is already in the list.'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5)); // the message goes away
    await tester.pumpAndSettle();

    await review(tester);
    expect(find.text('Enter a quantity above zero, with at most 6 decimals.'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Quantity'), '2');
    await choose(tester, find.text('PCS').last, 'BOX');
    await tester.enterText(find.widgetWithText(TextField, 'Bill or reference number'), 'B-77');

    await review(tester);
    expect(find.text('Godown: Station road'), findsOneWidget);
    expect(find.text('+2 BOX  Lux soap'), findsOneWidget);
    await tester.tap(find.text('Save stock'));
    await tester.pumpAndSettle();

    final request = h.backend.lastRequest('POST', '/v1/stock/inwards');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(requestBody(request), {
      'godownId': 'g2',
      'lines': [
        {'productId': 'p1', 'quantity': '2', 'unit': 'BOX'},
      ],
      'note': null,
      'reference': 'B-77',
      'source': 'INWARD',
    });
    expect(find.text('Stock saved'), findsOneWidget);
    expect(find.text('LUX-100: 48 PCS'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Change stock'), findsOneWidget);
  });

  testWidgets('opening stock already there is explained', (tester) async {
    final (h, data) = await openStock(tester);
    data.refuseNext = 'OPENING_STOCK_EXISTS';
    await startDocument(tester, 'Opening stock');
    await choose(tester, find.text('Godown'), 'Main godown');
    await addProduct(tester, 'Tata salt');
    await tester.enterText(find.widgetWithText(TextField, 'Quantity'), '50.5');
    await review(tester);
    await tester.tap(find.text('Save stock'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/stock/inwards'))['source'], 'OPENING');
    expect(find.textContaining('opening stock can'), findsOneWidget);
    expect(find.text('Stock saved'), findsNothing);
  });

  testWidgets('adjusts stock: damage only removes, other needs a note', (tester) async {
    final (h, data) = await openStock(tester);
    await startDocument(tester, 'Adjust stock');
    await choose(tester, find.text('Godown'), 'Main godown');
    await addProduct(tester, 'Lux soap');
    await tester.enterText(find.widgetWithText(TextField, 'Quantity'), '3');

    await review(tester);
    expect(find.text('Choose a reason.'), findsOneWidget);

    await choose(tester, find.text('Reason'), 'Other');
    await review(tester);
    expect(find.text('Say what happened.'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Note (needed for Other)'), 'Found behind the shelf');
    await reveal(tester, find.text('Add'));
    await tester.tap(find.text('Add'));
    await tester.pumpAndSettle();

    // Damage can only take stock away.
    await tester.scrollUntilVisible(find.text('Reason'), -100, scrollable: find.byType(Scrollable).first);
    await choose(tester, find.text('Other').first, 'Damaged');
    await review(tester);
    expect(find.text('-3 PCS  Lux soap'), findsOneWidget);

    data.refuseNext = 'INSUFFICIENT_STOCK';
    await tester.tap(find.text('Save stock'));
    await tester.pumpAndSettle();
    expect(find.text('Not enough stock in this godown.'), findsOneWidget);

    // The same content again is a new attempt the backend answers afresh.
    await review(tester);
    await tester.tap(find.text('Save stock'));
    await tester.pumpAndSettle();
    final request = h.backend.lastRequest('POST', '/v1/stock/adjustments');
    expect(requestBody(request), {
      'godownId': 'g1',
      'lines': [
        {'productId': 'p1', 'quantity': '-3', 'unit': null},
      ],
      'reason': 'DAMAGE',
      'note': 'Found behind the shelf',
    });
    expect(find.text('Stock saved'), findsOneWidget);
  });

  testWidgets('a worker who may only receive sees no balances, and their one godown is chosen', (tester) async {
    final backend = FakeBackend(
      memberships: [membership('b1', 'Sharma Traders', role: 'WORKER')],
      workerPermissions: {
        'b1': ['STOCK_INWARD', 'PRODUCT_READ'],
      },
    );
    final (h, _) = await openStock(tester, backend: backend, data: FakeStock()..godowns.removeLast());
    expect(find.textContaining("you don't have permission to see stock levels"), findsOneWidget);
    expect(h.backend.requests.where((r) => r.path == '/v1/stock/balances'), isEmpty);

    await tester.tap(find.text('Change stock'));
    await tester.pumpAndSettle();
    expect(find.text('Adjust stock'), findsNothing);
    await tester.tap(find.text('Receive stock'));
    await tester.pumpAndSettle();
    expect(find.text('Main godown'), findsOneWidget);
  });
}
