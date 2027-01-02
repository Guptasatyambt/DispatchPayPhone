import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/features/imports/data/import_repository.dart';
import 'package:dispatchpay/features/reports/data/reports_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../orders/orders_test.dart' show choose, reveal, tapVisible;

/// The report and export endpoints of one business, in memory.
class FakeReports {
  final exports = <String, Map<String, Object?>>{};
  final _reads = <String, int>{};

  /// Whether the member has `PRODUCT_COST_READ`: batch values are null without.
  bool seesCost = true;

  /// What a new export turns into once built.
  String outcome = 'READY';

  Map<String, Object?> _export(String id, String report, String? asOf) => {
    'id': id,
    'report': report,
    'asOf': asOf ?? '2026-12-06',
    'status': 'QUEUED',
    'fileName': null,
    'rowCount': null,
    'downloadUrl': null,
    'errorCode': null,
    'errorMessage': null,
    'createdAt': '2026-12-06T10:00:00Z',
    'expiresAt': null,
  };

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    switch ((o.method, o.path)) {
      case ('GET', '/v1/reports/summary'):
        return FakeResponse(200, {
          'asOf': o.queryParameters['asOf'] ?? '2026-12-06',
          'totalOutstanding': 845000,
          'overdueAmount': 312000,
          'openInvoices': 14,
          'overdueInvoices': 5,
          'customersOwing': 6,
        });
      case ('GET', '/v1/reports/aging'):
        const amounts = {
          'notDue': 30000,
          'days1To30': 0,
          'days31To60': 50000,
          'days61To90': 0,
          'daysOver90': 0,
          'total': 80000,
        };
        return const FakeResponse(200, {
          'asOf': '2026-12-06',
          'customers': [
            {'customerId': 'c1', 'customerName': 'Ravi Stores', 'openInvoices': 3, 'amounts': amounts},
          ],
          'total': amounts,
        });
      case ('GET', '/v1/reports/unmatched'):
        return const FakeResponse(200, {
          'asOf': '2026-12-06',
          'unappliedPayments': [
            {
              'id': 'r12',
              'number': 'RCT-000012',
              'kind': 'CASH',
              'customerId': 'c1',
              'customerName': 'Ravi Stores',
              'receivedOn': '2026-11-27',
              'amount': 12000,
              'unappliedAmount': 2000,
            },
          ],
          'unappliedTotal': 2000,
          'unassignedBankCredits': <Object?>[],
          'unassignedTotal': 0,
          'openClaims': [
            {
              'id': 'pc4',
              'number': 'PC-000004',
              'method': 'CASH',
              'customerName': 'Ravi Stores',
              'paidOn': '2026-12-05',
              'amount': 1500,
            },
          ],
          'openClaimsTotal': 1500,
        });
      case ('GET', '/v1/godowns'):
        return const FakeResponse(200, {
          'items': [
            {'id': 'g1', 'name': 'Main godown', 'status': 'ACTIVE'},
            {'id': 'g2', 'name': 'Shop', 'status': 'ACTIVE'},
          ],
          'page': 0,
          'size': 30,
          'totalElements': 2,
          'totalPages': 1,
        });
      case ('GET', '/v1/reports/near-expiry'):
        Map<String, Object?> row(String batch, String expiry, int days, String status, int value) => {
          'productId': 'p1',
          'productName': 'Amul Milk',
          'sku': 'MILK-1L',
          'baseUnit': 'PCS',
          'godownId': 'g1',
          'godownName': 'Main godown',
          'batchId': 'id-$batch',
          'batchNumber': batch,
          'expiryDate': expiry,
          'daysToExpiry': days,
          'status': status,
          'quantity': '24',
          'value': seesCost ? value : null,
        };
        return FakeResponse(200, {
          'asOf': '2026-12-06',
          'days': o.queryParameters['days'] ?? 30,
          'godownId': o.queryParameters['godownId'],
          'rows': [
            row('B-090', '2026-12-01', -5, 'EXPIRED', 120000),
            row('B-101', '2026-12-16', 10, 'NEAR_EXPIRY', 132000),
          ],
          'totals': {
            'expiredBatches': 1,
            'nearExpiryBatches': 1,
            'expiredValue': seesCost ? 120000 : null,
            'nearExpiryValue': seesCost ? 132000 : null,
          },
        });
      case ('POST', '/v1/exports'):
        final body = requestBody(o);
        final id = 'e${exports.length + 1}';
        exports[id] = _export(id, body['report']! as String, body['asOf'] as String?);
        return FakeResponse(202, exports[id]);
    }
    if (o.method == 'GET' && segments.length == 3 && segments[1] == 'exports') {
      final id = segments[2];
      final export = exports[id]!;
      // Built after the first look; every look at a ready one signs a new link.
      final reads = _reads[id] = (_reads[id] ?? 0) + 1;
      if (reads == 1) {
        export['status'] = 'RUNNING';
      } else if (outcome == 'READY') {
        export
          ..['status'] = 'READY'
          ..['fileName'] = '${(export['report']! as String).toLowerCase()}-2026-12-06.csv'
          ..['rowCount'] = 7
          ..['downloadUrl'] = 'https://files.example.com/$id.csv?sig=$reads'
          ..['expiresAt'] = '2026-12-13T10:15:00Z';
      } else {
        export
          ..['status'] = 'FAILED'
          ..['errorCode'] = 'ACCESS_DENIED';
      }
      return FakeResponse(200, export);
    }
    return null;
  }
}

Future<(AppHarness, FakeReports, List<Uri>)> openReports(WidgetTester tester, {FakeReports? data}) async {
  data ??= FakeReports();
  final opened = <Uri>[];
  final backend = FakeBackend()..onRequest = data.handle;
  final h = await pumpApp(
    tester,
    session: harnessSession(),
    selected: 'b1',
    backend: backend,
    overrides: [
      linkOpenerProvider.overrideWithValue((uri) async {
        opened.add(uri);
        return true;
      }),
    ],
  );
  h.container.read(routerProvider).go(AppFeature.reports.path);
  await tester.pumpAndSettle();
  return (h, data, opened);
}

/// Lets a request and page push finish without reaching the 2 s poll.
Future<void> settleBeforePoll(WidgetTester tester) async {
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

void main() {
  testWidgets('shows the summary, aging and unmatched money, as of a chosen date', (tester) async {
    final (h, _, _) = await openReports(tester);
    expect(h.backend.lastRequest('GET', '/v1/reports/summary').queryParameters['asOf'], isNull);
    expect(find.text('As of today'), findsOneWidget);
    expect(find.text('₹8,450.00'), findsOneWidget);
    expect(find.text('₹3,120.00'), findsOneWidget);
    expect(find.text('14'), findsOneWidget);

    await tester.tap(find.text('As of today'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('1').first);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/reports/summary').queryParameters['asOf'], '2026-12-01');
    expect(find.text('As of Dec 1, 2026'), findsOneWidget);
    await tester.tap(find.text('Today'));
    await tester.pumpAndSettle();
    expect(find.text('As of today'), findsOneWidget);

    await tester.tap(find.text('Aging'));
    await tester.pumpAndSettle();
    await reveal(tester, find.text('Ravi Stores'));
    expect(find.text('3 open invoices'), findsOneWidget);
    expect(find.text('Not due ₹300.00\n31–60 days late ₹500.00'), findsOneWidget);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Unmatched money'));
    await tester.pumpAndSettle();
    await reveal(tester, find.textContaining('₹20.00 of ₹120.00 not applied'));
    expect(find.textContaining('₹20.00 of ₹120.00 not applied'), findsOneWidget);
    await reveal(tester, find.textContaining('PC-000004'));
    expect(find.text('None.'), findsOneWidget);
  });

  testWidgets('near expiry lists batches with values, by days and godown', (tester) async {
    final (h, _, _) = await openReports(tester);
    await tapVisible(tester, find.text('Near expiry'));
    Map<String, Object?> query() => h.backend.lastRequest('GET', '/v1/reports/near-expiry').queryParameters;
    expect(query()['days'], isNull);
    expect(query()['godownId'], isNull);
    expect(find.text('Expired value'), findsOneWidget);
    expect(find.textContaining('expire within 30 days'), findsOneWidget);
    await reveal(tester, find.textContaining('B-090'));
    expect(find.text('Expired 5 days ago'), findsOneWidget);
    await reveal(tester, find.textContaining('B-101'));
    expect(find.textContaining('B-101'), findsOneWidget);
    expect(find.textContaining('10 days'), findsOneWidget);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Days from settings'));
    await tester.tap(find.text('Within 60 days').last);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('All godowns'));
    await tester.tap(find.text('Main godown').last);
    await tester.pumpAndSettle();
    expect(query()['days'], 60);
    expect(query()['godownId'], 'g1');
    expect(find.textContaining('expire within 60 days'), findsOneWidget);
  });

  testWidgets('near expiry shows no values without cost access', (tester) async {
    await openReports(tester, data: FakeReports()..seesCost = false);
    await tapVisible(tester, find.text('Near expiry'));
    expect(find.text('Expired batches'), findsOneWidget);
    expect(find.text('Expired value'), findsNothing);
    await reveal(tester, find.textContaining('B-101'));
    expect(find.textContaining('₹'), findsNothing);
  });

  testWidgets('the near-expiry export says which days and godowns it uses', (tester) async {
    final (h, _, _) = await openReports(tester);
    await tapVisible(tester, find.text('Near expiry'));
    await tapVisible(tester, find.text('Export CSV'));
    expect(find.textContaining('expiry warning days from settings'), findsOneWidget);
    await reveal(tester, find.text('Create export'));
    await tester.tap(find.text('Create export'));
    await settleBeforePoll(tester);
    expect(requestBody(h.backend.lastRequest('POST', '/v1/exports')), {'asOf': null, 'report': 'NEAR_EXPIRY'});
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Ready'), findsOneWidget);
  });

  testWidgets('exports a report, waits for it, and downloads it through a fresh link', (tester) async {
    final (h, _, opened) = await openReports(tester);
    await tester.tap(find.text('Aging'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Export CSV'));
    await tester.pumpAndSettle();
    expect(find.text('No exports yet.'), findsOneWidget);

    await reveal(tester, find.text('Create export'));
    await tester.tap(find.text('Create export'));
    await settleBeforePoll(tester);
    final request = h.backend.lastRequest('POST', '/v1/exports');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(requestBody(request), {'asOf': null, 'report': 'AGING'});
    expect(find.text('Being made'), findsOneWidget);
    expect(find.text('The file is being made. This page updates by itself.'), findsOneWidget);

    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Ready'), findsOneWidget);
    expect(find.text('aging-2026-12-06.csv · 7 rows'), findsOneWidget);

    int reads() => h.backend.requests.where((r) => r.method == 'GET' && r.path == '/v1/exports/e1').length;
    final before = reads();
    await tester.tap(find.text('Download'));
    await tester.pumpAndSettle();
    // A fresh look gives a link that has not timed out.
    expect(reads(), before + 1);
    expect(opened.single.toString(), 'https://files.example.com/e1.csv?sig=${reads()}');

    // The export stays listed on this phone.
    await tester.pageBack();
    await tester.pumpAndSettle();
    expect(find.text('Exports from this phone'), findsOneWidget);
    expect(find.text('Ready'), findsOneWidget);
  });

  testWidgets('an export refused at build time says why and can be exported again', (tester) async {
    final data = FakeReports()..outcome = 'FAILED';
    final (h, _, _) = await openReports(tester, data: data);
    h.container.read(routerProvider).go(AppFeature.exports.path);
    await tester.pumpAndSettle();
    await choose(tester, find.byType(DropdownButtonFormField<ReportKind>), 'Unmatched money');
    await tapVisible(tester, find.text('Create export'));
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Failed'), findsOneWidget);
    expect(find.text('No file was made: you can no longer export reports.'), findsOneWidget);

    data.outcome = 'READY';
    await tester.tap(find.text('Export again'));
    await tester.pumpAndSettle();
    expect(
      [for (final r in h.backend.requests.where((r) => r.method == 'POST')) requestBody(r)['report']],
      ['UNMATCHED', 'UNMATCHED'],
    );
    await tester.pump(const Duration(seconds: 3));
    await tester.pumpAndSettle();
    expect(find.text('Ready'), findsOneWidget);
  });
}
