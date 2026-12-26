import 'package:dispatchpay/core/data/dashboards.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/features/shell/app_shell.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';

const _home = {
  'asOf': '2026-12-18',
  'from': '2026-11-19',
  'days': 30,
  'queues': {
    'ordersToConfirm': 5,
    'invoicesDue': 3,
    'pricePending': 1,
    'overdueInvoices': 2,
    'dispatchesPending': 8,
    'returnsToInspect': 4,
  },
  'inventory': {'godowns': 2, 'inStock': 412, 'outOfStock': 9},
  'customerPayments': {'totalOutstanding': '350000.00', 'notDue': '252000.00', 'receivedInPeriod': '124000.00'},
};

const _payments = {
  'asOf': '2026-12-18',
  'from': '2026-11-19',
  'days': 30,
  'received': {
    'current': '350000.00',
    'previous': '312500.00',
    'daily': [
      {'date': '2026-12-17', 'amount': '0.00'},
      {'date': '2026-12-18', 'amount': '12000.00'},
    ],
  },
  'outstanding': {'total': '120000.00', 'overdue': '85000.00', 'overdueInvoices': 7},
  'unappliedTotal': '4500.00',
  'mostOverdue': {'customerId': 'c1', 'customerName': 'ABC Traders', 'amount': '85000.00'},
};

const _sales = {
  'asOf': '2026-12-18',
  'from': '2026-11-19',
  'days': 30,
  'orders': {'current': 120, 'previous': 100, 'value': '480000.00', 'previousValue': '400000.00'},
  'dispatched': {'current': 98, 'previous': 89},
  'returns': {'current': 12, 'previous': 11},
};

FakeBackend _backend() => FakeBackend()
  ..onRequest = (o) async => switch (o.path) {
    '/v1/dashboard/home' => const FakeResponse(200, _home),
    '/v1/dashboard/payments' => const FakeResponse(200, _payments),
    '/v1/dashboard/sales' => const FakeResponse(200, _sales),
    _ => null,
  };

void main() {
  test('dashboard money arrives as rupee strings and is kept as paise', () {
    expect(dashboardPaise('350000.00'), 35000000);
    expect(dashboardPaise('0.5'), 50);
    expect(dashboardPaise('-12.30'), -1230);
    expect(dashboardPaise(null), isNull);
    expect(dashboardPaise('abc'), isNull);
  });

  testWidgets('Home shows the dashboard: six queues two rows high, stock and customer payments', (tester) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: _backend());
    expect(app.backend.lastRequest('GET', '/v1/dashboard/home').uri.queryParameters['days'], '30');

    for (final (label, count) in [
      ('Orders to confirm', '5'),
      ('Dispatches pending', '8'),
      ('Invoices due', '3'),
      ('Returns to inspect', '4'),
      ('Prices pending', '1'),
      ('Overdue invoices', '2'),
    ]) {
      final card = find.ancestor(of: find.text(label), matching: find.byType(InkWell)).first;
      expect(
        find.descendant(of: card, matching: find.text(count)),
        findsOneWidget,
        reason: label,
      );
    }
    // The third column (prices pending, overdue) starts right of the screen's middle.
    final first = tester.getTopLeft(find.text('Orders to confirm'));
    final below = tester.getTopLeft(find.text('Dispatches pending'));
    final third = tester.getTopLeft(find.text('Prices pending'));
    expect(below.dx, first.dx, reason: 'one column, two rows');
    expect(below.dy, greaterThan(first.dy));
    expect(third.dx, greaterThan(1080 / 2));

    expect(find.text('412'), findsOneWidget);
    expect(find.text('₹3,50,000'), findsOneWidget);
    expect(find.text('72%'), findsOneWidget); // 2,52,000 of 3,50,000 not yet due
    expect(find.text('₹1,24,000'), findsOneWidget);
  });

  testWidgets('Payments and Sales show their dashboards with trends', (tester) async {
    tester.view.physicalSize = const Size(1080, 4000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: _backend());
    final tabBar = find.byType(AppBottomTabs);

    await tester.tap(find.descendant(of: tabBar, matching: find.text('Payments')));
    await tester.pumpAndSettle();
    expect(app.location, AppTab.payments.path);
    expect(find.text('₹3,50,000'), findsOneWidget);
    expect(find.text('12%'), findsOneWidget); // 3,50,000 against 3,12,500
    expect(find.text('₹85,000'), findsOneWidget);
    expect(find.text('7 invoices'), findsOneWidget);
    expect(find.text('₹4,500'), findsOneWidget);
    expect(find.text('₹85,000 is overdue for ABC Traders'), findsOneWidget);

    await tester.tap(find.descendant(of: tabBar, matching: find.text('Sales')));
    await tester.pumpAndSettle();
    expect(find.text('120'), findsOneWidget);
    expect(find.text('98'), findsOneWidget);
    expect(find.text('₹4,80,000'), findsOneWidget);
    expect(find.text('20%'), findsWidgets); // orders and sales value both up 20%
  });

  testWidgets('a figure the member may not read is left out', (tester) async {
    final backend =
        FakeBackend(
            memberships: [membership('b1', 'Sharma Traders', role: 'WORKER')],
            workerPermissions: {
              'b1': ['ORDER_READ'],
            },
          )
          ..onRequest = (o) async => o.path == '/v1/dashboard/home'
              ? const FakeResponse(200, {
                  'queues': {'ordersToConfirm': 5},
                  'inventory': null,
                  'customerPayments': null,
                })
              : null;
    await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
    expect(find.text('Orders to confirm'), findsOneWidget);
    expect(find.text('Prices pending'), findsNothing);
    expect(find.text('Inventory & godowns'), findsNothing);
    expect(find.text('Customer payment status'), findsNothing);
  });
}
