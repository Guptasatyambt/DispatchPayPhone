import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/ui/dashboard.dart';
import 'package:dispatchpay/features/imports/data/import_repository.dart';
import 'package:dispatchpay/features/imports/data/import_types.dart';
import 'package:dispatchpay/features/imports/presentation/import_detail_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';

const storageUrl = 'https://storage.example.com/imports/b1/i1/source.csv?sig=abc';

/// The imports endpoints of one business, in memory. After validate or
/// commit the import reports "in progress" once, then [outcome].
class FakeImports {
  final imports = <String, Map<String, Object?>>{};

  /// What validation ends in: VALIDATED, or INVALID with row errors.
  String outcome = 'VALIDATED';
  Map<String, Object?>? failure;
  List<Map<String, Object?>> rows = [
    {
      'rowNumber': 2,
      'values': {'sku': 'SOAP-01', 'name': 'Lux Soap', 'baseUnit': 'PCS'},
      'errors': <Object>[],
    },
    {
      'rowNumber': 3,
      'values': {'sku': 'SOAP-02', 'name': 'Dove Soap', 'baseUnit': 'PCS'},
      'errors': <Object>[],
    },
    {
      'rowNumber': 4,
      'values': {'sku': 'SOAP-03', 'name': 'Pears Soap', 'baseUnit': 'PCS'},
      'errors': <Object>[],
    },
  ];
  int _pendingPolls = 0;

  Map<String, Object?> _view(Map<String, Object?> i, {bool errorsOnly = false}) {
    final status = i['status'];
    final checked = status != 'AWAITING_UPLOAD' && status != 'VALIDATING';
    final shown = errorsOnly ? rows.where((r) => (r['errors']! as List).isNotEmpty).toList() : rows;
    final errorRows = rows.where((r) => (r['errors']! as List).isNotEmpty).length;
    return {
      ...i,
      if (checked) ...{
        'columns': ['sku', 'name', 'baseUnit'],
        'totalRows': rows.length,
        'errorRows': errorRows,
        'commitAvailable': status == 'VALIDATED',
        'failure': status == 'INVALID' || status == 'FAILED' ? failure : null,
        'rows': {'items': shown, 'page': 0, 'size': 50, 'totalElements': shown.length, 'totalPages': 1},
      },
    };
  }

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    if (segments.length < 2 || segments[1] != 'imports') return null;
    final id = segments.length > 2 ? segments[2] : null;
    final action = segments.length > 3 ? segments[3] : null;
    switch ((o.method, id, action)) {
      case ('POST', null, null):
        final body = requestBody(o);
        final created = {
          'id': 'i${imports.length + 1}',
          'type': body['type'],
          'fileName': body['fileName'],
          'sizeBytes': body['sizeBytes'],
          'status': 'AWAITING_UPLOAD',
          'createdAt': harnessNow.toIso8601String(),
        };
        imports[created['id']! as String] = created;
        return FakeResponse(201, {
          ...created,
          'upload': {
            'url': storageUrl,
            'method': 'PUT',
            'headers': {'content-type': 'text/csv'},
            'expiresAt': harnessNow.add(const Duration(minutes: 15)).toIso8601String(),
          },
        });
      case ('POST', final String id, 'validate'):
        imports[id]!['status'] = 'VALIDATING';
        _pendingPolls = 1;
        return FakeResponse(202, _view(imports[id]!));
      case ('POST', final String id, 'commit'):
        imports[id]!['status'] = 'COMMITTING';
        _pendingPolls = 1;
        return FakeResponse(202, _view(imports[id]!));
      case ('GET', _, 'errors'):
        return const FakeResponse(200, {
          'url': 'https://storage.example.com/errors.csv',
          'fileName': 'errors.csv',
          'expiresAt': '2026-12-06T10:05:00Z',
        });
      case ('GET', final String id, null):
        final i = imports[id]!;
        if (_pendingPolls > 0) {
          _pendingPolls--;
        } else if (i['status'] == 'VALIDATING') {
          i['status'] = outcome;
        } else if (i['status'] == 'COMMITTING') {
          i['status'] = 'COMMITTED';
        }
        return FakeResponse(200, _view(i, errorsOnly: o.queryParameters['errorsOnly'] == true));
    }
    return null;
  }
}

class ImportsHarness {
  ImportsHarness(this.app, this.data, this.storage, this.opened);

  final AppHarness app;
  final FakeImports data;
  final FakeAdapter storage;
  final List<Uri> opened;
}

Future<ImportsHarness> openImports(
  WidgetTester tester, {
  PickedCsv? file,
  String role = 'OWNER',
  List<String> permissions = const [],
  Future<FakeResponse> Function(RequestOptions)? onUpload,
}) async {
  final data = FakeImports();
  final opened = <Uri>[];
  final storage = FakeAdapter(onUpload ?? (_) async => const FakeResponse(200));
  final backend = FakeBackend(
    memberships: [membership('b1', 'Sharma Traders', role: role)],
    workerPermissions: {'b1': permissions},
  )..onRequest = data.handle;
  final app = await pumpApp(
    tester,
    session: harnessSession(),
    selected: 'b1',
    backend: backend,
    overrides: [
      storageDioProvider.overrideWithValue(Dio()..httpClientAdapter = storage),
      csvPickerProvider.overrideWithValue(
        () async =>
            file ?? PickedCsv('soaps.csv', Uint8List.fromList(utf8.encode('sku,name,baseUnit\nSOAP-01,Lux,PCS\n'))),
      ),
      linkOpenerProvider.overrideWithValue((uri) async {
        opened.add(uri);
        return true;
      }),
    ],
  );
  app.container.read(routerProvider).go('/f/imports');
  await tester.pumpAndSettle();
  return ImportsHarness(app, data, storage, opened);
}

/// Lets requests finish without waiting for progress bars to stop spinning.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 10; i++) {
    await tester.pump(const Duration(milliseconds: 50));
  }
}

/// Scrolls the page until [finder] is fully on screen.
Future<void> reveal(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 100, scrollable: find.byType(Scrollable).first);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
}

Future<void> startProductsImport(WidgetTester tester) async {
  await tester.tap(find.text('New import'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Products'));
  await tester.pumpAndSettle();
  await reveal(tester, find.text('Choose CSV file'));
  await tester.tap(find.text('Choose CSV file'));
  await tester.pumpAndSettle();
}

Future<void> uploadAndCheck(WidgetTester tester) async {
  await reveal(tester, find.text('Upload and check'));
  await tester.tap(find.text('Upload and check'));
  await settle(tester);
}

void main() {
  testWidgets('with no imports yet, explains what imports are for', (tester) async {
    await openImports(tester);
    expect(find.textContaining('No imports yet'), findsOneWidget);
    expect(find.text('New import'), findsOneWidget);
  });

  testWidgets('upload, check and import a products file', (tester) async {
    final h = await openImports(tester);
    await startProductsImport(tester);
    expect(find.text('soaps.csv'), findsOneWidget);
    await uploadAndCheck(tester);

    final create = h.app.backend.lastRequest('POST', '/v1/imports');
    expect(requestBody(create), {'fileName': 'soaps.csv', 'sizeBytes': 34, 'type': 'PRODUCTS'});
    expect(create.headers['Idempotency-Key'], isNotNull);
    final upload = h.storage.requests.single;
    expect(upload.method, 'PUT');
    expect(upload.uri.toString(), storageUrl);
    expect(upload.headers['content-type'], 'text/csv');
    expect(upload.headers['content-length'], 34);
    expect(upload.headers.containsKey('Authorization'), isFalse);
    expect(upload.headers.containsKey('X-Business-Id'), isFalse);
    expect(h.app.backend.lastRequest('POST', '/v1/imports/i1/validate').headers['Idempotency-Key'], isNotNull);

    expect(find.text('Checking every row of your file…'), findsOneWidget);
    await tester.pump(importPollInterval);
    await settle(tester);
    expect(find.text('Ready to import'), findsOneWidget);
    expect(find.textContaining('All 3 rows are ready'), findsOneWidget);
    expect(find.text('SOAP-01 · Lux Soap · PCS'), findsOneWidget);

    await tester.tap(find.text('Import 3 rows'));
    await tester.pumpAndSettle();
    expect(find.textContaining('all together or not at all'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Import'));
    await settle(tester);
    expect(h.app.backend.lastRequest('POST', '/v1/imports/i1/commit').headers['Idempotency-Key'], isNotNull);
    expect(find.text('Saving the records…'), findsOneWidget);
    await tester.pump(importPollInterval);
    await settle(tester);
    expect(find.text('3 rows imported.'), findsOneWidget);

    // The import is remembered for this business.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('soaps.csv'), findsOneWidget);
    expect(h.app.container.read(importHistoryProvider).single.id, 'i1');
  });

  testWidgets('rows with errors are explained and can be downloaded', (tester) async {
    final h = await openImports(tester);
    h.data
      ..outcome = 'INVALID'
      ..failure = {'code': 'ROW_ERRORS', 'message': 'Some rows have errors'}
      ..rows[1]['errors'] = [
        {'column': 'sku', 'code': 'ALREADY_EXISTS', 'message': 'SKU exists'},
      ]
      ..rows[2]['errors'] = [
        {'column': 'baseUnit', 'code': 'INVALID_UNIT', 'message': 'bad unit'},
      ];
    await startProductsImport(tester);
    await uploadAndCheck(tester);
    await tester.pump(importPollInterval);
    await settle(tester);

    expect(find.text('Has errors'), findsOneWidget);
    expect(find.text('Some rows have errors.'), findsOneWidget);
    expect(find.text('sku: already exists'), findsOneWidget);
    await reveal(tester, find.text('baseUnit: unknown unit'));
    expect(find.text('baseUnit: unknown unit'), findsOneWidget);
    expect(find.text('Import 3 rows'), findsNothing);

    await reveal(tester, find.text('Only errors'));
    await tester.tap(find.text('Only errors'));
    await settle(tester);
    expect(h.app.backend.lastRequest('GET', '/v1/imports/i1').queryParameters['errorsOnly'], isTrue);
    expect(find.text('Row 2'), findsNothing);
    expect(find.text('Row 3'), findsOneWidget);

    await reveal(tester, find.text('Download rows with errors'));
    await tester.tap(find.text('Download rows with errors'));
    await settle(tester);
    expect(h.opened.single.toString(), 'https://storage.example.com/errors.csv');
  });

  testWidgets('a bad header is explained in the app language', (tester) async {
    final h = await openImports(tester);
    h.data
      ..outcome = 'INVALID'
      ..failure = {'code': 'HEADER_INVALID', 'message': 'Unknown column: colour'}
      ..rows = [];
    await startProductsImport(tester);
    await uploadAndCheck(tester);
    await tester.pump(importPollInterval);
    await settle(tester);
    expect(find.textContaining('missing, unknown or repeated column'), findsOneWidget);
    expect(find.text('Start a new import'), findsOneWidget);
    expect(find.text('Download rows with errors'), findsNothing);
  });

  testWidgets('checks the file before uploading', (tester) async {
    await openImports(tester, file: PickedCsv('stock.xlsx', Uint8List.fromList([1, 2, 3])));
    await startProductsImport(tester);
    expect(find.text('Choose a .csv file.'), findsOneWidget);
    final button = tester.widget<FilledButton>(find.widgetWithText(FilledButton, 'Upload and check'));
    expect(button.onPressed, isNull);
  });

  testWidgets('rejects a file over 2 MB', (tester) async {
    await openImports(tester, file: PickedCsv('big.csv', Uint8List(2 * 1024 * 1024 + 1)));
    await startProductsImport(tester);
    expect(find.textContaining('over 2 MB'), findsOneWidget);
  });

  testWidgets('a failed upload is retried without starting a second import', (tester) async {
    var uploads = 0;
    final h = await openImports(
      tester,
      onUpload: (_) async => ++uploads == 1 ? const FakeResponse(503) : const FakeResponse(200),
    );
    await startProductsImport(tester);
    await uploadAndCheck(tester);
    await tester.pumpAndSettle();
    expect(find.text('Try again'), findsOneWidget);

    await tester.tap(find.text('Try again'));
    await settle(tester);
    expect(h.app.backend.requests.where((r) => r.method == 'POST' && r.path == '/v1/imports'), hasLength(1));
    expect(h.storage.requests, hasLength(2));
    expect(find.text('Checking every row of your file…'), findsOneWidget);
    await tester.pump(importPollInterval);
    await settle(tester);
  });

  testWidgets('types the member may not import are shown but disabled', (tester) async {
    await openImports(tester, role: 'WORKER', permissions: ['IMPORT_MANAGE', 'PRODUCT_MANAGE']);
    await tester.tap(find.text('New import'));
    await tester.pumpAndSettle();
    expect(find.text('You don\'t have permission to import these.'), findsNWidgets(3));
    final customers = tester.widget<DashboardRow>(find.widgetWithText(DashboardRow, 'Customers'));
    expect(customers.onTap, isNull);
  });

  testWidgets('the template leaves buying prices out without cost access', (tester) async {
    await openImports(tester, role: 'WORKER', permissions: ['IMPORT_MANAGE', 'PRODUCT_MANAGE']);
    await startProductsImport(tester);
    expect(find.textContaining('batchTracked', skipOffstage: false), findsWidgets);
    expect(find.textContaining('buyingPrice', skipOffstage: false), findsNothing);
  });

  testWidgets('a wrong batch is explained in the app language', (tester) async {
    final h = await openImports(tester);
    h.data
      ..outcome = 'INVALID'
      ..rows = [
        {
          'rowNumber': 2,
          'values': {'sku': 'MILK-1L'},
          'errors': [
            {'column': 'batchNumber', 'code': 'INVALID_BATCH', 'message': 'This product is tracked in batches'},
          ],
        },
      ];
    await startProductsImport(tester);
    await uploadAndCheck(tester);
    await tester.pump(importPollInterval);
    await settle(tester);
    expect(find.textContaining('batch number or dates are missing or wrong', skipOffstage: false), findsOneWidget);
  });

  test('every template has one example value per column, with or without costs', () {
    for (final type in ImportType.values.where((t) => t.columns.isNotEmpty)) {
      for (final seesCost in [true, false]) {
        final (columns, example) = type.template(seesCost: seesCost);
        expect(example.split(','), hasLength(columns.length), reason: type.wire);
        expect(columns.contains(ImportType.costColumn), seesCost && type.columns.contains(ImportType.costColumn));
      }
    }
    final (columns, example) = ImportType.openingStock.template(seesCost: false);
    expect(ImportType.headerOf(columns), 'sku,godown,quantity,unit,batchNumber,manufactureDate,expiryDate');
    expect(example, 'MILK-1L,Main godown,12,BOX,B-101,2026-12-01,2027-06-30');
  });
}
