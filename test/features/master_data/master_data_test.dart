import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';

/// Godowns, products and customers of one business, in memory.
class FakeMasterData {
  final godowns = <Map<String, Object?>>[
    {'id': 'g1', 'name': 'Main godown', 'version': 0},
  ];

  final products = <Map<String, Object?>>[
    {
      'id': 'p1',
      'sku': 'TEA-500',
      'name': 'Assam Tea',
      'baseUnit': 'PCS',
      'brand': 'Tata',
      'packSize': '500 g',
      'price': 25000,
      'status': 'ACTIVE',
      'version': 3,
      'aliases': [
        {'id': 'a1', 'alias': 'chai patti'},
      ],
      'conversions': [
        {'unit': 'BOX', 'factor': '12'},
      ],
    },
    {
      'id': 'p2',
      'sku': 'TEA-250',
      'name': 'Assam Tea',
      'baseUnit': 'PCS',
      'brand': 'Tata',
      'packSize': '250 g',
      'status': 'ACTIVE',
      'version': 0,
      'aliases': <Object>[],
      'conversions': <Object>[],
    },
  ];

  final customers = <Map<String, Object?>>[
    {
      'id': 'c1',
      'username': 'sharma-stores',
      'name': 'Sharma Stores',
      'phone': '9812345678',
      'version': 1,
      'aliases': <Object>[],
      'credit': {'creditLimit': 5000000, 'paymentTermsDays': 15},
    },
  ];

  /// Batches of p1.
  final batches = <Map<String, Object?>>[
    {
      'id': 'b1',
      'productId': 'p1',
      'batchNumber': 'B-099',
      'expiryDate': '2026-12-01',
      'cost': {'buyingPrice': 6000},
      'version': 0,
    },
    {
      'id': 'b2',
      'productId': 'p1',
      'batchNumber': 'B-101',
      'manufactureDate': '2026-11-01',
      'expiryDate': '2027-06-30',
      'cost': {'buyingPrice': 6000},
      'version': 2,
    },
  ];

  /// When set, a PATCH of a batch or of batch tracking answers 409 with this code.
  String? refuseWith;

  /// When set, the next PATCH answers 409 VERSION_CONFLICT.
  bool conflictNext = false;

  /// Whether `credit` is left out, as for a member without receivables access.
  bool hideCredit = false;

  static Map<String, Object?> _page(List<Map<String, Object?>> items) => {
    'items': items,
    'page': 0,
    'size': 30,
    'totalElements': items.length,
    'totalPages': 1,
  };

  static Map<String, Object?> _summary(Map<String, Object?> p) => {
    for (final key in ['id', 'sku', 'name', 'baseUnit', 'brand', 'packSize', 'price', 'status']) key: p[key],
  };

  Map<String, Object?> _customer(Map<String, Object?> c) => {...c, if (hideCredit) 'credit': null};

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    final id = segments.length > 2 ? segments[2] : null;
    switch ((o.method, segments.length > 1 ? segments[1] : '', segments.length)) {
      case ('GET', 'godowns', 2):
        return FakeResponse(200, _page(godowns));
      case ('POST', 'godowns', 2):
        final godown = {'id': 'g${godowns.length + 1}', 'name': requestBody(o)['name'], 'version': 0};
        godowns.add(godown);
        return FakeResponse(201, godown);
      case ('GET', 'products', 2):
        final q = (o.queryParameters['q'] as String?)?.toLowerCase();
        final includeInactive = o.queryParameters['includeInactive'] == true;
        final found = products.where(
          (p) =>
              (includeInactive || p['status'] == 'ACTIVE') &&
              (q == null || '${p['sku']} ${p['name']}'.toLowerCase().contains(q)),
        );
        return FakeResponse(200, _page(found.map(_summary).toList()));
      case ('POST', 'products', 2):
        final body = requestBody(o);
        if (products.any((p) => p['sku'] == body['sku'])) {
          return FakeResponse(
            409,
            problem(
              409,
              'CONFLICT',
              errors: [
                {'field': 'sku', 'message': 'SKU already used'},
              ],
            ),
          );
        }
        final product = {
          ...body,
          'id': 'p${products.length + 1}',
          'status': 'ACTIVE',
          'version': 0,
          'aliases': <Object>[],
          'conversions': <Object>[],
        };
        products.add(product);
        return FakeResponse(201, product);
      case ('GET', 'products', 3):
        return FakeResponse(200, products.firstWhere((p) => p['id'] == id));
      case ('PATCH', 'products', 3):
        if (conflictNext) {
          conflictNext = false;
          return FakeResponse(409, problem(409, 'VERSION_CONFLICT'));
        }
        if (refuseWith case final code?) return FakeResponse(409, problem(409, code));
        final product = products.firstWhere((p) => p['id'] == id);
        final body = requestBody(o)..remove('version');
        product
          ..addAll(body)
          ..['version'] = (product['version']! as int) + 1;
        return FakeResponse(200, product);
      case ('GET', 'products', 4) when segments[3] == 'batches':
        return FakeResponse(200, batches);
      case ('PATCH', 'products', 5) when segments[3] == 'batches':
        if (refuseWith case final code?) return FakeResponse(409, problem(409, code));
        final batch = batches.firstWhere((b) => b['id'] == segments[4]);
        batch
          ..addAll(requestBody(o)..remove('version'))
          ..['version'] = (batch['version']! as int) + 1;
        return FakeResponse(200, batch);
      case ('PUT', 'products', 4):
        final product = products.firstWhere((p) => p['id'] == id);
        product
          ..['conversions'] = requestBody(o)['conversions']
          ..['version'] = (product['version']! as int) + 1;
        return FakeResponse(200, product);
      case ('POST', 'products', 4):
        final product = products.firstWhere((p) => p['id'] == id);
        product['aliases'] = [
          ...product['aliases']! as List,
          {'id': 'a-new', 'alias': requestBody(o)['alias']},
        ];
        return FakeResponse(201, product);
      case ('GET', 'customers', 2):
        return FakeResponse(
          200,
          _page([
            for (final c in customers)
              {
                for (final key in ['id', 'username', 'name', 'contactPerson', 'phone']) key: c[key],
              },
          ]),
        );
      case ('POST', 'customers', 2):
        final body = requestBody(o);
        final customer = {
          ...body,
          'id': 'c${customers.length + 1}',
          'version': 0,
          'aliases': <Object>[],
          'credit': {'creditLimit': body['creditLimit'], 'paymentTermsDays': body['paymentTermsDays'] ?? 0},
        };
        customers.add(customer);
        return FakeResponse(201, _customer(customer));
      case ('GET', 'customers', 3):
        return FakeResponse(200, _customer(customers.firstWhere((c) => c['id'] == id)));
      case ('POST', 'customers', 4) when segments[3] == 'opening-balance':
        final body = requestBody(o);
        customers.firstWhere((c) => c['id'] == id)['openingBalance'] = body;
        return const FakeResponse(201, {'id': 'inv-ob'});
    }
    return null;
  }
}

Future<(AppHarness, FakeMasterData)> openFeature(
  WidgetTester tester,
  String path, {
  String role = 'OWNER',
  List<String> permissions = const [],
}) async {
  final data = FakeMasterData();
  final backend = FakeBackend(
    memberships: [membership('b1', 'Sharma Traders', role: role)],
    workerPermissions: {'b1': permissions},
  )..onRequest = data.handle;
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  h.container.read(routerProvider).go(path);
  await tester.pumpAndSettle();
  return (h, data);
}

Map<String, Object?> withoutNulls(Map<String, Object?> body) => {
  for (final e in body.entries)
    if (e.value != null) e.key: e.value,
};

Finder field(String label) => find.widgetWithText(TextFormField, label);

/// Scrolls the form until the field labelled [label] shows, then types [text].
Future<void> reveal(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 100, scrollable: find.byType(Scrollable).first);
  await tester.pumpAndSettle();
}

Future<void> enterVisible(WidgetTester tester, String label, String text) async {
  await tester.scrollUntilVisible(field(label), 100, scrollable: find.byType(Scrollable).first);
  await tester.enterText(field(label), text);
}

void main() {
  group('Products', () {
    testWidgets('lists products with what tells similar ones apart', (tester) async {
      await openFeature(tester, '/f/products');
      expect(find.text('Assam Tea'), findsNWidgets(2));
      expect(find.text('TEA-500 · Tata · 500 g · per PCS'), findsOneWidget);
      expect(find.text('TEA-250 · Tata · 250 g · per PCS'), findsOneWidget);
    });

    testWidgets('search sends the query once typing pauses', (tester) async {
      final (h, _) = await openFeature(tester, '/f/products');
      await tester.enterText(find.byType(TextField).first, '250');
      await tester.pump(const Duration(milliseconds: 400));
      await tester.pumpAndSettle();
      expect(h.backend.lastRequest('GET', '/v1/products').queryParameters['q'], '250');
      expect(find.text('TEA-500 · Tata · 500 g · per PCS'), findsNothing);
      expect(find.text('TEA-250 · Tata · 250 g · per PCS'), findsOneWidget);
    });

    testWidgets('detail shows conversions and other names', (tester) async {
      await openFeature(tester, '/f/products');
      await tester.tap(find.text('TEA-500 · Tata · 500 g · per PCS'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('1 BOX = 12 PCS'));
      await reveal(tester, find.text('chai patti'));
      await reveal(tester, find.text('Deactivate'));
    });

    testWidgets('adding a product sends paise and an idempotency key', (tester) async {
      final (h, data) = await openFeature(tester, '/f/products');
      await tester.tap(find.text('Add product'));
      await tester.pumpAndSettle();
      await tester.enterText(field('SKU'), 'SUGAR-1');
      await tester.enterText(field('Name'), 'Sugar');
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('KG').last);
      await tester.pumpAndSettle();
      await tester.enterText(field('Price per KG'), '45.50');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      final request = h.backend.lastRequest('POST', '/v1/products');
      expect(requestBody(request), {
        'sku': 'SUGAR-1',
        'name': 'Sugar',
        'baseUnit': 'KG',
        'brand': null,
        'packSize': null,
        'price': 4550,
        'buyingPrice': null,
        'batchTracked': false,
      });
      expect(request.headers['Idempotency-Key'], isNotNull);
      expect(data.products, hasLength(3));
      expect(find.text('SUGAR-1 · per KG'), findsOneWidget);
    });

    testWidgets('form checks the SKU and base unit before sending', (tester) async {
      final (h, _) = await openFeature(tester, '/f/products');
      await tester.tap(find.text('Add product'));
      await tester.pumpAndSettle();
      await tester.enterText(field('SKU'), '-bad');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.textContaining('starting with a letter or digit'), findsOneWidget);
      expect(find.text('Required'), findsNWidgets(2)); // name and base unit
      expect(h.backend.requests.where((r) => r.method == 'POST'), isEmpty);
    });

    testWidgets('a duplicate SKU shows next to the field', (tester) async {
      await openFeature(tester, '/f/products');
      await tester.tap(find.text('Add product'));
      await tester.pumpAndSettle();
      await tester.enterText(field('SKU'), 'TEA-500');
      await tester.enterText(field('Name'), 'Tea');
      await tester.tap(find.byType(DropdownButtonFormField<String>));
      await tester.pumpAndSettle();
      await tester.tap(find.text('PCS').last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.text('SKU already used'), findsOneWidget);
    });

    testWidgets('editing sends only what changed, with the version', (tester) async {
      final (h, _) = await openFeature(tester, '/f/products');
      await tester.tap(find.text('TEA-500 · Tata · 500 g · per PCS'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Pack size'), '');
      await tester.enterText(field('Price per PCS'), '260');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(requestBody(h.backend.lastRequest('PATCH', '/v1/products/p1')), {
        'packSize': null,
        'price': 26000,
        'version': 3,
      });
      expect(find.text('₹260.00'), findsWidgets); // the top card and the details
    });

    testWidgets('a version conflict explains and reloads', (tester) async {
      final (_, data) = await openFeature(tester, '/f/products');
      await tester.tap(find.text('TEA-500 · Tata · 500 g · per PCS'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      data.conflictNext = true;
      await tester.enterText(field('Name'), 'Assam Tea Gold');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Someone else changed this record'), findsOneWidget);
    });

    Future<void> openTea(WidgetTester tester) async {
      await tester.tap(find.text('TEA-500 · Tata · 500 g · per PCS'));
      await tester.pumpAndSettle();
    }

    testWidgets('the owner sets the buying price and batch tracking, and sees the warning', (tester) async {
      final (h, data) = await openFeature(tester, '/f/products');
      await openTea(tester);
      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      await enterVisible(tester, 'Buying price per PCS', '300');
      await reveal(tester, find.text('Track batches and expiry'));
      await tester.tap(find.text('Track batches and expiry'));
      await tester.pumpAndSettle();
      data.products.first
        ..['cost'] = {'buyingPrice': 30000}
        ..['warnings'] = [
          {'code': 'BUYING_PRICE_ABOVE_SELLING_PRICE', 'message': 'x'},
        ];
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(requestBody(h.backend.lastRequest('PATCH', '/v1/products/p1')), {
        'buyingPrice': 30000,
        'batchTracked': true,
        'version': 3,
      });
      expect(find.text('The buying price is above the selling price.'), findsWidgets);
      await reveal(tester, find.text('₹300.00'));
      await reveal(tester, find.text('Batches'));
    });

    testWidgets('without cost access the buying price is neither shown nor sent', (tester) async {
      final (h, _) = await openFeature(
        tester,
        '/f/products',
        role: 'WORKER',
        permissions: ['PRODUCT_READ', 'PRODUCT_MANAGE'],
      );
      await openTea(tester);
      expect(find.text('Buying price per PCS'), findsNothing);
      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Track batches and expiry'));
      expect(find.text('Buying price per PCS'), findsNothing);
      await tester.tap(find.text('Track batches and expiry'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(requestBody(h.backend.lastRequest('PATCH', '/v1/products/p1')), {'batchTracked': true, 'version': 3});
    });

    testWidgets('batch tracking refused because of stock is explained at the switch', (tester) async {
      final (_, data) = await openFeature(tester, '/f/products');
      await openTea(tester);
      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Track batches and expiry'));
      await tester.tap(find.text('Track batches and expiry'));
      data.refuseWith = 'CONFLICT';
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.textContaining('This product has stock'), findsOneWidget);
    });

    Future<(AppHarness, FakeMasterData)> openBatches(
      WidgetTester tester, {
      String role = 'OWNER',
      List<String> permissions = const [],
    }) async {
      final (h, data) = await openFeature(tester, '/f/products', role: role, permissions: permissions);
      data.products.first['batchTracked'] = true;
      if (role == 'WORKER') {
        for (final b in data.batches) {
          b['cost'] = null;
        }
      }
      await openTea(tester);
      await reveal(tester, find.text('Batches'));
      await tester.tap(find.text('Batches'));
      await tester.pumpAndSettle();
      return (h, data);
    }

    testWidgets('lists batches, marks expired ones and corrects one', (tester) async {
      final (h, _) = await openBatches(tester);
      expect(find.text('Expired'), findsOneWidget);
      expect(find.textContaining('Buying price ₹60.00 per PCS'), findsNWidgets(2));
      await tester.tap(find.text('B-101'));
      await tester.pumpAndSettle();
      await tester.enterText(find.widgetWithText(TextField, 'Batch number'), 'B-102');
      await tester.tap(find.byIcon(Icons.clear));
      await tester.pumpAndSettle();
      await tester.enterText(find.widgetWithText(TextField, 'Buying price per PCS'), '65');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      final request = h.backend.lastRequest('PATCH', '/v1/products/p1/batches/b2');
      expect(requestBody(request), {
        'batchNumber': 'B-102',
        'manufactureDate': null,
        'buyingPrice': 6500,
        'version': 2,
      });
      expect(request.headers['Idempotency-Key'], isNotNull);
      expect(find.text('B-102'), findsOneWidget);
    });

    testWidgets('a batch number already used shows at the field', (tester) async {
      final (_, data) = await openBatches(tester);
      await tester.tap(find.text('B-101'));
      await tester.pumpAndSettle();
      data.refuseWith = 'CONFLICT';
      await tester.enterText(find.widgetWithText(TextField, 'Batch number'), 'b-099');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.textContaining('already has a batch with this number'), findsOneWidget);
    });

    testWidgets('a worker who only reads products sees batches without cost and cannot edit', (tester) async {
      await openBatches(tester, role: 'WORKER', permissions: ['PRODUCT_READ']);
      expect(find.text('B-101'), findsOneWidget);
      expect(find.textContaining('Buying price'), findsNothing);
      await tester.tap(find.text('B-101'));
      await tester.pumpAndSettle();
      expect(find.text('Correct batch'), findsNothing);
    });

    testWidgets('deactivating asks first and sends the status', (tester) async {
      final (h, data) = await openFeature(tester, '/f/products');
      await tester.tap(find.text('TEA-500 · Tata · 500 g · per PCS'));
      await tester.pumpAndSettle();
      await reveal(tester, find.text('Deactivate'));
      await tester.tap(find.text('Deactivate'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Its history stays'), findsOneWidget);
      await tester.tap(find.widgetWithText(FilledButton, 'Deactivate'));
      await tester.pumpAndSettle();
      expect(requestBody(h.backend.lastRequest('PATCH', '/v1/products/p1')), {'status': 'INACTIVE', 'version': 3});
      expect(data.products.first['status'], 'INACTIVE');
      expect(find.text('Activate again'), findsOneWidget);
    });

    testWidgets('conversions are checked and replaced as a whole', (tester) async {
      final (h, _) = await openFeature(tester, '/f/products');
      await tester.tap(find.text('TEA-500 · Tata · 500 g · per PCS'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Edit'));
      await tester.pumpAndSettle();
      await tester.tap(find.text('Add unit'));
      await tester.pumpAndSettle();
      await tester.tap(find.byType(DropdownButtonFormField<String>).last);
      await tester.pumpAndSettle();
      await tester.tap(find.text('DOZEN').last);
      await tester.pumpAndSettle();
      await tester.enterText(field('Equals').last, '0');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.textContaining('above 0'), findsOneWidget);

      await tester.enterText(field('Equals').last, '144');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(requestBody(h.backend.lastRequest('PUT', '/v1/products/p1/unit-conversions')), {
        'conversions': [
          {'factor': '12', 'unit': 'BOX'},
          {'factor': '144', 'unit': 'DOZEN'},
        ],
        'version': 3,
      });
      expect(find.text('1 DOZEN = 144 PCS'), findsOneWidget);
    });

    testWidgets('a worker without PRODUCT_MANAGE only reads', (tester) async {
      await openFeature(tester, '/f/products', role: 'WORKER', permissions: ['PRODUCT_READ']);
      expect(find.text('Add product'), findsNothing);
      await tester.tap(find.text('TEA-500 · Tata · 500 g · per PCS'));
      await tester.pumpAndSettle();
      expect(find.byTooltip('Edit'), findsNothing);
      expect(find.text('Deactivate'), findsNothing);
      expect(find.text('Add name'), findsNothing);
    });
  });

  group('Godowns', () {
    testWidgets('owner adds a godown', (tester) async {
      final (h, data) = await openFeature(tester, '/f/godowns');
      expect(find.text('Main godown'), findsOneWidget);
      await tester.tap(find.text('Add godown'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, 'Second godown');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(requestBody(h.backend.lastRequest('POST', '/v1/godowns')), {'name': 'Second godown'});
      expect(data.godowns, hasLength(2));
      expect(find.text('Second godown'), findsOneWidget);
    });
  });

  group('Customers', () {
    testWidgets('owner sees credit and adds a customer with an opening balance', (tester) async {
      final (h, _) = await openFeature(tester, '/f/customers');
      expect(find.text('Sharma Stores'), findsOneWidget);
      await tester.tap(find.text('Add customer'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Username'), 'gupta-kirana');
      await tester.enterText(field('Name'), 'Gupta Kirana');
      await enterVisible(tester, 'Credit limit', '20000');
      await enterVisible(tester, 'Payment terms (days)', '30');
      await enterVisible(tester, 'Amount owed', '1500');
      await tester.scrollUntilVisible(find.text('Save'), 100, scrollable: find.byType(Scrollable).first);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();

      expect(withoutNulls(requestBody(h.backend.lastRequest('POST', '/v1/customers'))), {
        'name': 'Gupta Kirana',
        'username': 'gupta-kirana',
        'creditLimit': 2000000,
        'openingBalance': {'amount': 150000, 'asOfDate': '2026-12-06'},
        'paymentTermsDays': 30,
      });
      expect(find.text('Gupta Kirana'), findsOneWidget);
    });

    testWidgets('detail shows credit to those who may see receivables', (tester) async {
      await openFeature(tester, '/f/customers');
      await tester.tap(find.text('Sharma Stores'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(find.text('15 days'), 100, scrollable: find.byType(Scrollable).first);
      await tester.pumpAndSettle();
      expect(find.text('Credit limit'), findsOneWidget);
      expect(find.text('₹50,000.00'), findsOneWidget);
      expect(find.text('15 days'), findsOneWidget);
    });

    testWidgets('a worker without receivables access sees no credit fields', (tester) async {
      final (h, data) = await openFeature(
        tester,
        '/f/customers',
        role: 'WORKER',
        permissions: ['CUSTOMER_READ', 'CUSTOMER_MANAGE'],
      );
      data.hideCredit = true;
      await tester.tap(find.text('Add customer'));
      await tester.pumpAndSettle();
      expect(field('Credit limit'), findsNothing);
      expect(field('Amount owed'), findsNothing);
      await tester.enterText(field('Username'), 'bad name');
      await tester.enterText(field('Name'), 'Verma');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(find.textContaining('Use 3–40 letters'), findsOneWidget);
      expect(h.backend.requests.where((r) => r.method == 'POST'), isEmpty);
    });

    testWidgets('editing a customer sends only what changed', (tester) async {
      final (h, _) = await openFeature(tester, '/f/customers');
      await tester.tap(find.text('Sharma Stores'));
      await tester.pumpAndSettle();
      await tester.tap(find.byTooltip('Edit'));
      await tester.pumpAndSettle();
      await tester.enterText(field('Contact person'), 'Ramesh');
      await enterVisible(tester, 'Credit limit', '');
      await tester.scrollUntilVisible(find.text('Save'), 100, scrollable: find.byType(Scrollable).first);
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(requestBody(h.backend.lastRequest('PATCH', '/v1/customers/c1')), {
        'contactPerson': 'Ramesh',
        'creditLimit': null,
        'version': 1,
      });
    });

    testWidgets('an existing customer gets an opening balance from the detail', (tester) async {
      final (h, _) = await openFeature(tester, '/f/customers');
      await tester.tap(find.text('Sharma Stores'));
      await tester.pumpAndSettle();
      await tester.scrollUntilVisible(
        find.widgetWithText(TextButton, 'Add'),
        100,
        scrollable: find.byType(Scrollable).first,
      );
      await tester.ensureVisible(find.widgetWithText(TextButton, 'Add'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(TextButton, 'Add'));
      await tester.pumpAndSettle();
      await tester.enterText(find.byType(TextField).last, '999.99');
      await tester.tap(find.text('Save'));
      await tester.pumpAndSettle();
      expect(requestBody(h.backend.lastRequest('POST', '/v1/customers/c1/opening-balance')), {
        'amount': 99999,
        'asOfDate': '2026-12-06',
      });
      expect(find.text('₹999.99'), findsOneWidget);
    });
  });
}
