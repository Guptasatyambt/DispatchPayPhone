import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../dispatches/dispatches_test.dart' show FakeDispatches, openDispatch;
import '../orders/orders_test.dart' show choose, enter, reveal, tapVisible;

/// The invoice, credit and statement endpoints of one business, in memory;
/// everything else comes from [dispatches].
class FakeReceivables {
  final dispatches = FakeDispatches();
  final invoices = <String, Map<String, Object?>>{};
  final credits = <String, Map<String, Object?>>{};

  FakeReceivables() {
    invoices['i1'] = _invoice(
      'i1',
      number: 'INV-101',
      total: 68720,
      date: '2026-12-01',
      due: '2026-12-16',
      review: 'Dispatch DSP-000001 was partly reversed (WRONG_QUANTITY)',
    );
    invoices['i2'] = _invoice(
      'i2',
      kind: 'OPENING_BALANCE',
      total: 150000,
      date: '2026-11-30',
      due: '2026-11-30',
      overdue: true,
    );
  }

  Map<String, Object?> _invoice(
    String id, {
    String? number,
    String kind = 'INVOICE',
    required int total,
    required String date,
    required String due,
    bool overdue = false,
    String? review,
    List<Map<String, Object?>> charges = const [],
    int goods = 0,
    int discount = 0,
  }) => {
    'id': id,
    'kind': kind,
    'source': 'EXTERNAL',
    'number': number,
    'customer': {'id': 'c1', 'name': 'Ravi Stores'},
    'invoiceDate': date,
    'dueDate': due,
    'goodsAmount': goods == 0 ? total : goods,
    'discountAmount': discount,
    'charges': charges,
    'totalAmount': total,
    'creditedAmount': 0,
    'adjustedAmount': 0,
    'outstandingAmount': total,
    'status': 'OPEN',
    'overdue': overdue,
    'reviewStatus': review == null ? 'NONE' : 'NEEDS_REVIEW',
    'reviewNote': review,
    'dispatches': <Object?>[],
    'credits': <Object?>[],
    'version': 0,
  };

  Map<String, Object?> _summary(Map<String, Object?> v) => {
    for (final k in [
      'id',
      'kind',
      'number',
      'customer',
      'invoiceDate',
      'dueDate',
      'totalAmount',
      'outstandingAmount',
      'status',
      'overdue',
      'reviewStatus',
    ])
      k: v[k],
  };

  /// Adds a pending credit note created by [createdBy] and returns its id.
  String addPendingCredit({String createdBy = 'm-someone'}) {
    final id = 'cn${credits.length + 1}';
    credits[id] = {
      'id': id,
      'kind': 'CREDIT_NOTE',
      'number': 'CN-00000${credits.length + 1}',
      'customer': {'id': 'c1', 'name': 'Ravi Stores'},
      'invoiceId': 'i1',
      'invoiceNumber': 'INV-101',
      'type': 'PRICE_CORRECTION',
      'amount': 5000,
      'date': '2026-12-05',
      'status': 'PENDING_APPROVAL',
      'createdByMembershipId': createdBy,
      'createdAt': '2026-12-05T10:00:00Z',
      'version': 0,
    };
    return id;
  }

  /// Adds an invoice issued on confirming dispatch d2, with one line still
  /// unpriced, and returns its id.
  String addPricePendingInvoice() {
    const id = 'i9';
    invoices[id] = {
      ..._invoice(id, number: 'SH2612-00003', total: 0, date: '2026-12-06', due: '2026-12-21'),
      'source': 'DISPATCH',
      'status': 'PRICE_PENDING',
      'outstandingAmount': 0,
      'taxAmount': 0,
      'unpricedLines': 1,
      'lines': [
        {
          'line': 1,
          'id': 'il1',
          'productId': 'p1',
          'sku': 'LUX-100',
          'productName': 'Lux soap',
          'dispatchLineId': 'dl2',
          'quantity': '3',
          'unit': 'PCS',
          'unitFactor': '1',
          'baseQuantity': '3',
          'baseUnit': 'PCS',
          'unitPrice': null,
          'discountPercent': '0.00',
          'taxRate': '0.00',
          'amount': null,
          'discountAmount': null,
          'taxAmount': null,
          'totalAmount': null,
        },
      ],
      'dispatches': [
        {'dispatchId': 'd2', 'dispatchNumber': 'DSP-000002'},
      ],
    };
    return id;
  }

  /// Adds a pending credit note built from return r1 and returns its id.
  String addReturnCredit() {
    final id = 'cn${credits.length + 1}';
    credits[id] = {
      'id': id,
      'kind': 'CREDIT_NOTE',
      'source': 'RETURN',
      'number': 'CN-00000${credits.length + 1}',
      'customer': {'id': 'c1', 'name': 'Ravi Stores'},
      'invoiceId': 'i1',
      'invoiceNumber': 'INV-101',
      'returnId': 'r1',
      'type': 'SALES_RETURN',
      'amount': 1800,
      'date': '2026-12-06',
      'status': 'PENDING_APPROVAL',
      'createdByMembershipId': 'm-someone',
      'createdAt': '2026-12-06T10:00:00Z',
      'lines': [
        {
          'line': 1,
          'id': 'cl1',
          'productName': 'Lux soap',
          'sku': 'LUX-100',
          'quantity': '2',
          'unit': 'PCS',
          'priceUnit': 'PCS',
          'unitPrice': 900,
          'amount': 1800,
          'totalAmount': 1800,
        },
      ],
      'version': 0,
    };
    return id;
  }

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    switch ((o.method, o.path)) {
      case ('GET', '/v1/invoices'):
        final q = o.queryParameters;
        return FakeResponse(200, {
          'items': [
            for (final v in invoices.values.toList().reversed)
              if ((q['status'] == null || q['status'] == v['status']) &&
                  (q['overdue'] != true || v['overdue'] == true) &&
                  (q['needsReview'] != true || v['reviewStatus'] == 'NEEDS_REVIEW') &&
                  (q['customerId'] == null || q['customerId'] == 'c1'))
                _summary(v),
          ],
          'nextCursor': null,
        });
      case ('POST', '/v1/invoices'):
        final body = requestBody(o);
        final id = 'i${invoices.length + 1}';
        final lines = (body['lines']! as List<Object?>).cast<Map<String, Object?>>();
        final priced = lines.every((l) => l['unitPrice'] != null);
        invoices[id] = {
          ..._invoice(
            id,
            number: 'SH2612-00001',
            total: 10920,
            date: body['invoiceDate']! as String,
            due: '2027-01-05',
          ),
          'source': 'ISSUED',
          'status': priced ? 'OPEN' : 'PRICE_PENDING',
          'lines': <Object?>[],
        };
        return FakeResponse(201, invoices[id]);
      case ('GET', '/v1/credit-notes') || ('GET', '/v1/receivable-adjustments'):
        final kind = o.path.contains('credit-notes') ? 'CREDIT_NOTE' : 'ADJUSTMENT';
        final status = o.queryParameters['status'];
        return FakeResponse(200, {
          'items': [
            for (final c in credits.values.toList().reversed)
              if (c['kind'] == kind && (status == null || c['status'] == status)) c,
          ],
          'nextCursor': null,
        });
      case ('POST', '/v1/credit-notes') || ('POST', '/v1/receivable-adjustments'):
        final body = requestBody(o);
        final note = o.path.contains('credit-notes');
        final id = '${note ? 'cn' : 'adj'}${credits.length + 1}';
        final invoice = invoices[body['invoiceId']];
        credits[id] = {
          'id': id,
          'kind': note ? 'CREDIT_NOTE' : 'ADJUSTMENT',
          'number': note ? 'CN-000001' : 'ADJ-000001',
          'customer': {'id': 'c1', 'name': 'Ravi Stores'},
          'invoiceId': body['invoiceId'],
          'invoiceNumber': invoice?['number'],
          'returnId': body['returnId'],
          'type': body[note ? 'reason' : 'type'],
          'amount': body['amount'],
          'date': body['date'] ?? '2026-12-06',
          'note': body['note'],
          'status': 'PENDING_APPROVAL',
          'createdByMembershipId': 'm-b1',
          'createdAt': '2026-12-06T10:00:00Z',
          'version': 0,
        };
        return FakeResponse(201, credits[id]);
    }
    if (segments.length >= 3 && segments[1] == 'invoices') {
      final invoice = invoices[segments[2]]!;
      if (o.method == 'GET') return FakeResponse(200, invoice);
      if (o.method == 'PATCH') {
        // Prices every line; the fake takes the first line's price.
        final line = ((requestBody(o)['lines']! as List<Object?>).first! as Map<String, Object?>);
        final price = line['unitPrice']! as int;
        final total = price * 3 * 105 ~/ 100;
        invoice
          ..['status'] = 'OPEN'
          ..['unpricedLines'] = 0
          ..['goodsAmount'] = price * 3
          ..['taxAmount'] = total - price * 3
          ..['totalAmount'] = total
          ..['outstandingAmount'] = total
          ..['version'] = 1;
        return FakeResponse(200, invoice);
      }
      invoice
        ..['reviewStatus'] = 'NONE'
        ..['reviewNote'] = requestBody(o)['note']
        ..['version'] = 1;
      return FakeResponse(200, invoice);
    }
    if (segments.length >= 3 && (segments[1] == 'credit-notes' || segments[1] == 'receivable-adjustments')) {
      final credit = credits[segments[2]]!;
      if (o.method == 'GET') return FakeResponse(200, credit);
      if (o.method == 'PATCH') {
        final price =
            (((requestBody(o)['lines']! as List<Object?>).first! as Map<String, Object?>)['unitPrice']! as int);
        final line = (credit['lines']! as List<Object?>).first! as Map<String, Object?>;
        line
          ..['unitPrice'] = price
          ..['amount'] = price * 2
          ..['totalAmount'] = price * 2;
        credit
          ..['amount'] = price * 2
          ..['version'] = 1;
        return FakeResponse(200, credit);
      }
      final approve = segments[3] == 'approve';
      credit
        ..['status'] = approve ? 'APPROVED' : 'REJECTED'
        ..['decidedAt'] = '2026-12-06T11:00:00Z'
        ..['decisionNote'] = requestBody(o)['note'];
      return FakeResponse(200, credit);
    }
    if (segments.length == 4 && segments[1] == 'customers' && segments[3] == 'statement') {
      return const FakeResponse(200, {
        'customerId': 'c1',
        'customerName': 'Ravi Stores',
        'from': null,
        'to': '2026-12-06',
        'openingBalance': 0,
        'entries': [
          {
            'date': '2026-11-30',
            'type': 'OPENING_BALANCE',
            'id': 'i2',
            'debit': 150000,
            'credit': 0,
            'balance': 150000,
          },
          {
            'date': '2026-12-01',
            'type': 'INVOICE',
            'id': 'i1',
            'number': 'INV-101',
            'debit': 68720,
            'credit': 0,
            'balance': 218720,
          },
          {
            'date': '2026-12-05',
            'type': 'ADJUSTMENT_TDS',
            'id': 'adj9',
            'number': 'ADJ-000009',
            'debit': 0,
            'credit': 1000,
            'balance': 217720,
          },
        ],
        'totalDebit': 218720,
        'totalCredit': 1000,
        'closingBalance': 217720,
      });
    }
    if (segments.length == 4 && segments[1] == 'dispatches') {
      final dispatchId = segments[2];
      final linked = [
        for (final v in invoices.values)
          if ((v['dispatches']! as List<Object?>).any((d) => (d! as Map<String, Object?>)['dispatchId'] == dispatchId))
            _summary(v),
      ];
      if (segments[3] == 'invoice-suggestion') {
        return FakeResponse(200, {
          'dispatchId': dispatchId,
          'goodsAmount': 60000,
          'discountAmount': 6000,
          'taxAmount': 9720,
          'linkedInvoices': linked,
        });
      }
      if (segments[3] == 'invoice-link') {
        final body = requestBody(o);
        final fresh = body['invoice'] as Map<String, Object?>?;
        if (fresh != null && fresh['number'] == 'INV-101') {
          return FakeResponse(409, problem(409, 'CONFLICT'));
        }
        final Map<String, Object?> invoice;
        if (fresh == null) {
          invoice = invoices[body['invoiceId']]!;
        } else {
          final id = 'i${invoices.length + 1}';
          final charges = (fresh['charges']! as List<Object?>).cast<Map<String, Object?>>();
          final total =
              (fresh['goodsAmount']! as int) -
              (fresh['discountAmount']! as int) +
              charges.fold<int>(0, (sum, c) => sum + (c['amount']! as int));
          invoice = invoices[id] = _invoice(
            id,
            number: fresh['number']! as String,
            total: total,
            goods: fresh['goodsAmount']! as int,
            discount: fresh['discountAmount']! as int,
            date: fresh['invoiceDate']! as String,
            due: fresh['dueDate'] as String? ?? '2026-12-21',
            charges: [
              for (final c in charges) {'type': c['type'], 'label': c['label'] ?? 'Tax', 'amount': c['amount']},
            ],
          );
        }
        (invoice['dispatches']! as List<Object?>).add({'dispatchId': dispatchId, 'dispatchNumber': 'DSP-000001'});
        return FakeResponse(200, invoice);
      }
    }
    return dispatches.handle(o);
  }
}

Future<(AppHarness, FakeReceivables)> openAt(
  WidgetTester tester,
  String location, {
  FakeReceivables? data,
  FakeBackend? backend,
}) async {
  data ??= FakeReceivables();
  backend ??= FakeBackend();
  backend.onRequest = data.handle;
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  h.container.read(routerProvider).go(location);
  await tester.pumpAndSettle();
  return (h, data);
}

Future<void> openInvoice(WidgetTester tester, String title) async {
  await reveal(tester, find.textContaining(title).first);
  await tester.tap(find.textContaining(title).first);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('lists open invoices, with filters for overdue and review', (tester) async {
    final (h, _) = await openAt(tester, '/f/invoices');
    expect(h.backend.lastRequest('GET', '/v1/invoices').queryParameters['status'], 'OPEN');
    await reveal(tester, find.text('Opening balance · Nov 30, 2026 · Due Nov 30, 2026'));
    expect(find.text('INV-101 · Dec 1, 2026 · Due Dec 16, 2026'), findsOneWidget);
    expect(find.text('Opening balance · Nov 30, 2026 · Due Nov 30, 2026'), findsOneWidget);
    // Lists show whole rupees, as on the Payments page.
    expect(find.text('₹1,500'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Overdue'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/invoices').queryParameters['overdue'], true);
    expect(find.textContaining('INV-101', skipOffstage: false), findsNothing);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Needs review'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/invoices').queryParameters['needsReview'], true);
    await reveal(tester, find.textContaining('INV-101'));
    expect(find.textContaining('INV-101'), findsOneWidget);
  });

  testWidgets('clears the review flag of an invoice with a note', (tester) async {
    final (h, _) = await openAt(tester, '/f/invoices');
    await openInvoice(tester, 'INV-101');
    expect(find.text('Dispatch DSP-000001 was partly reversed (WRONG_QUANTITY)'), findsOneWidget);

    await tester.tap(find.text('Mark reviewed'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(find.text('Say what was done.'), findsOneWidget);
    await tester.enterText(find.byType(TextField).last, 'Credit note given');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();

    expect(requestBody(h.backend.lastRequest('POST', '/v1/invoices/i1/resolve-review')), {'note': 'Credit note given'});
    expect(find.text('Marked reviewed'), findsOneWidget);
    expect(find.text('Mark reviewed'), findsNothing);
  });

  testWidgets('links a dispatch to a new invoice filled in from the order prices', (tester) async {
    final (h, data) = await openAt(tester, '/f/dispatches');
    await openDispatch(tester, 'Dispatched');
    await reveal(tester, find.text('Link invoice'));
    expect(find.text('No invoices here.'), findsOneWidget);
    await tester.tap(find.text('Link invoice'));
    await tester.pumpAndSettle();

    expect(find.text('At order prices: goods ₹600.00, discount ₹60.00, tax ₹97.20'), findsOneWidget);
    expect(find.widgetWithText(TextField, '600.00'), findsOneWidget);
    await enter(tester, 'Invoice number', 'INV-101');
    await tapVisible(tester, find.text('Add charge'));
    await enter(tester, 'Charge', 'Freight');
    await enter(tester, 'Amount', '50');
    await reveal(tester, find.text('₹687.20'));

    await tapVisible(tester, find.widgetWithText(FilledButton, 'Link invoice'));
    expect(
      find.text('An invoice with this number is already recorded with other details. Pick it under Existing invoice.'),
      findsOneWidget,
    );

    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await tester.pumpAndSettle();
    await enter(tester, 'Invoice number', 'INV-102');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Link invoice'));
    final body = requestBody(h.backend.lastRequest('POST', '/v1/dispatches/d2/invoice-link'));
    expect(body['invoiceId'], isNull);
    final invoice = body['invoice']! as Map<String, Object?>;
    expect(invoice['number'], 'INV-102');
    expect(invoice['invoiceDate'], '2026-12-06');
    expect(invoice['dueDate'], isNull);
    expect((invoice['goodsAmount'], invoice['discountAmount']), (60000, 6000));
    expect(invoice['charges'], [
      {'amount': 9720, 'label': null, 'type': 'TAX'},
      {'amount': 5000, 'label': 'Freight', 'type': 'OTHER'},
    ]);

    // The invoice opens.
    expect(find.text('INV-102'), findsOneWidget);
    expect(data.invoices['i3']!['totalAmount'], 68720);
    await reveal(tester, find.text('DSP-000001'));
  });

  testWidgets("an invoice charge can be per unit of the dispatch's goods", (tester) async {
    final (h, _) = await openAt(tester, '/f/dispatches');
    await openDispatch(tester, 'Dispatched');
    await tapVisible(tester, find.text('Link invoice'));
    await enter(tester, 'Invoice number', 'INV-103');
    await tapVisible(tester, find.text('Add charge'));
    await enter(tester, 'Charge', 'Loading');
    await tapVisible(tester, find.text('Per unit'));
    await enter(tester, 'Rate per unit', '2');
    await reveal(tester, find.text('= ₹6.00 for 3 BOX'));
    await reveal(tester, find.text('₹643.20'));

    await tapVisible(tester, find.widgetWithText(FilledButton, 'Link invoice'));
    final invoice = requestBody(h.backend.lastRequest('POST', '/v1/dispatches/d2/invoice-link'))['invoice']!;
    expect((invoice as Map<String, Object?>)['charges'], [
      {'amount': 9720, 'label': null, 'type': 'TAX'},
      {'amount': 600, 'label': 'Loading · ₹2.00/unit', 'type': 'OTHER'},
    ]);
  });

  testWidgets('links a dispatch to an existing invoice of the customer', (tester) async {
    final (h, _) = await openAt(tester, '/f/dispatches');
    await openDispatch(tester, 'Dispatched');
    await tapVisible(tester, find.text('Link invoice'));
    await tester.tap(find.text('Existing invoice'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Link invoice'));
    expect(find.text('Choose an invoice.'), findsOneWidget);

    await tapVisible(tester, find.text('Choose an invoice'));
    expect(h.backend.lastRequest('GET', '/v1/invoices').queryParameters['customerId'], 'c1');
    await tester.tap(find.text('INV-101').last);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Link invoice'));
    expect(requestBody(h.backend.lastRequest('POST', '/v1/dispatches/d2/invoice-link')), {
      'invoiceId': 'i1',
      'invoice': null,
    });
    expect(find.text('Invoice INV-101 linked'), findsOneWidget);
  });

  testWidgets('gives a credit note against an invoice and the owner approves it', (tester) async {
    final (h, data) = await openAt(tester, '/f/invoices');
    await openInvoice(tester, 'INV-101');
    await tester.tap(find.text('New credit note'));
    await tester.pumpAndSettle();
    expect(find.text('INV-101'), findsOneWidget);

    await tapVisible(tester, find.text('Save'));
    expect(find.text('Choose a reason.'), findsOneWidget);
    expect(find.text('Enter an amount above zero, in rupees.'), findsOneWidget);

    await choose(tester, find.text('Reason'), 'Goods returned');
    await enter(tester, 'Amount', '150');
    await tapVisible(tester, find.text('Save'));
    expect(requestBody(h.backend.lastRequest('POST', '/v1/credit-notes')), {
      'customerId': 'c1',
      'invoiceId': 'i1',
      'returnId': null,
      'reason': 'SALES_RETURN',
      'amount': 15000,
      'date': null,
      'note': null,
    });

    // The credit note opens; the owner may approve what they created.
    expect(find.text('CN-000001'), findsOneWidget);
    expect(find.text('Waiting for approval'), findsOneWidget);
    await tester.pump(const Duration(seconds: 5));
    await tester.tap(find.text('Approve'));
    await tester.pumpAndSettle();
    expect(find.text('Ravi Stores will owe ₹150.00 less.'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Approve').last);
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/credit-notes/cn1/approve')), {'note': null});
    expect(find.text('Approved'), findsWidgets);
    expect(data.credits['cn1']!['status'], 'APPROVED');
  });

  testWidgets('writes an adjustment from the list; a write-off needs a note', (tester) async {
    final (h, _) = await openAt(tester, AppFeature.creditNotes.path);
    await tester.tap(find.text('Adjustments'));
    await tester.pumpAndSettle();
    expect(find.text('No adjustments here.'), findsOneWidget);
    await tester.tap(find.text('New adjustment'));
    await tester.pumpAndSettle();

    await tapVisible(tester, find.text('Save'));
    expect(find.text('Choose an invoice.'), findsOneWidget);
    await tapVisible(tester, find.text('Choose a customer'));
    await tester.tap(find.text('Ravi Stores').last);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Choose an invoice'));
    await tester.tap(find.text('INV-101').last);
    await tester.pumpAndSettle();
    await choose(tester, find.text('Type'), 'Write-off');
    await enter(tester, 'Amount', '10.50');
    await tapVisible(tester, find.text('Save'));
    expect(find.text('Say what happened.'), findsOneWidget);

    await enter(tester, 'Note (needed for a write-off)', 'Customer closed shop');
    await tapVisible(tester, find.text('Save'));
    expect(requestBody(h.backend.lastRequest('POST', '/v1/receivable-adjustments')), {
      'invoiceId': 'i1',
      'type': 'WRITE_OFF',
      'amount': 1050,
      'date': null,
      'note': 'Customer closed shop',
    });
    expect(find.text('ADJ-000001'), findsOneWidget);
  });

  testWidgets('a worker cannot approve what they created, but can reject what others did', (tester) async {
    final data = FakeReceivables();
    final own = data.addPendingCredit(createdBy: 'm-b1');
    data.addPendingCredit();
    final backend = FakeBackend(
      memberships: [membership('b1', 'Sharma Traders', role: 'WORKER')],
      workerPermissions: {
        'b1': ['INVOICE_READ', 'RECEIVABLE_ADJUST', 'CUSTOMER_READ'],
      },
    );
    final (h, _) = await openAt(tester, AppFeature.creditNotes.path, data: data, backend: backend);
    expect(h.backend.lastRequest('GET', '/v1/credit-notes').queryParameters['status'], 'PENDING_APPROVAL');

    await tester.tap(find.textContaining('CN-000001').first);
    await tester.pumpAndSettle();
    expect(find.text('Someone else must approve what you created.'), findsOneWidget);
    expect(find.text('Approve'), findsNothing);
    await tester.pageBack();
    await tester.pumpAndSettle();

    await tester.tap(find.textContaining('CN-000002').first);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reject'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'Wrong amount');
    await tester.tap(find.widgetWithText(FilledButton, 'Reject').last);
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/credit-notes/cn2/reject')), {'note': 'Wrong amount'});
    expect(find.text('Rejected'), findsWidgets);
    expect(data.credits[own]!['status'], 'PENDING_APPROVAL');
  });

  testWidgets("shows a customer's statement with the running balance", (tester) async {
    final (h, _) = await openAt(tester, '/f/invoices');
    await openInvoice(tester, 'INV-101');
    await tester.tap(find.byTooltip('Statement'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/customers/c1/statement').queryParameters, isEmpty);
    expect(find.text('Opening balance'), findsOneWidget);
    expect(find.text('Invoice · INV-101'), findsOneWidget);
    expect(find.text('TDS adjustment · ADJ-000009'), findsOneWidget);
    expect(find.text('Dec 1, 2026 · Balance ₹2,187.20'), findsOneWidget);
    // The totals are cards above the entries; the closing balance also ends the list.
    expect(find.text('Billed'), findsOneWidget);
    expect(find.text('Paid and credited'), findsOneWidget);
    expect(find.text('₹10.00'), findsWidgets);
    await reveal(tester, find.text('Closing balance').last);
    expect(find.text('₹2,177.20'), findsNWidgets(2));

    await tester.tap(find.text('Invoice · INV-101'));
    await tester.pumpAndSettle();
    expect(find.text('INV-101'), findsOneWidget);
  });

  testWidgets('a return that needs a credit note offers one', (tester) async {
    final data = FakeReceivables();
    final (h, _) = await openAt(tester, '/f/dispatches', data: data);
    await openDispatch(tester, 'Dispatched');
    await tester.tap(find.text('Record return'));
    await tester.pumpAndSettle();
    await enter(tester, 'Lux soap', '1');
    await choose(tester, find.byType(DropdownButtonFormField<String>), 'Needed');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Record return'));
    expect(find.text('RET-000001'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.tap(find.text('New credit note'));
    await tester.pumpAndSettle();
    expect(find.text('For return RET-000001'), findsOneWidget);
    await choose(tester, find.text('Reason'), 'Goods returned');
    await enter(tester, 'Amount', '300');
    await tapVisible(tester, find.text('Save'));
    final body = requestBody(h.backend.lastRequest('POST', '/v1/credit-notes'));
    expect((body['customerId'], body['returnId'], body['invoiceId']), ('c1', 'r1', null));
  });

  testWidgets('an invoice waiting for prices shows its lines and is priced', (tester) async {
    final data = FakeReceivables()..addPricePendingInvoice();
    final (h, _) = await openAt(tester, '/f/invoices', data: data);
    await tester.tap(find.widgetWithText(ChoiceChip, 'Needs prices'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/invoices').queryParameters['status'], 'PRICE_PENDING');
    await openInvoice(tester, 'SH2612-00003');

    expect(find.textContaining('From a dispatch'), findsOneWidget);
    expect(find.text('Waiting for prices'), findsOneWidget);
    expect(
      find.text('1 line has no price yet. Nothing is owed on this invoice until every line is priced.'),
      findsOneWidget,
    );
    await reveal(tester, find.text('3 PCS · No price yet'));
    expect(find.text('Outstanding'), findsNothing);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.widgetWithText(OutlinedButton, 'Add prices'));
    await tapVisible(tester, find.text('Save prices'));
    expect(find.text('Enter a price'), findsOneWidget);
    expect(h.backend.requests.where((r) => r.method == 'PATCH'), isEmpty);

    await enter(tester, 'Price per PCS', '25');
    await enter(tester, 'Tax', '5');
    await reveal(tester, find.text('₹78.75'));
    await tapVisible(tester, find.text('Save prices'));
    final body = requestBody(h.backend.lastRequest('PATCH', '/v1/invoices/i9'));
    expect(h.backend.lastRequest('PATCH', '/v1/invoices/i9').headers['Idempotency-Key'], isNotNull);
    expect(body['version'], 0);
    expect(body['lines'], [
      {'invoiceLineId': 'il1', 'discountPercent': '0', 'taxRate': '5', 'unitPrice': 2500},
    ]);
    expect((body['charges'], body['dueDate'], body['note']), (null, null, null));

    expect(find.text('Invoice SH2612-00003 is priced and now owed'), findsOneWidget);
    expect(find.text('Waiting for prices'), findsNothing);
    await reveal(tester, find.text('Outstanding'));
  });

  testWidgets('issues an invoice by hand with product lines', (tester) async {
    final (h, data) = await openAt(tester, AppFeature.invoiceIssuance.path);
    await tapVisible(tester, find.text('Issue invoice'));
    expect(find.text('Choose a customer.'), findsOneWidget);
    expect(find.text('Add at least one product.'), findsOneWidget);

    await tapVisible(tester, find.text('Choose a customer'));
    await tester.tap(find.text('Ravi Stores').last);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Add product'));
    await tester.tap(find.text('Lux soap').last);
    await tester.pumpAndSettle();
    await enter(tester, 'Quantity', '2');
    await enter(tester, 'Price per PCS', '50');
    await enter(tester, 'Discount', '10');
    await enter(tester, 'Tax', '18');
    await tapVisible(tester, find.text('Add charge'));
    await enter(tester, 'Charge', 'Freight');
    await enter(tester, 'Amount', '3');
    await reveal(tester, find.text('₹109.20'));

    await tapVisible(tester, find.text('Issue invoice'));
    final request = h.backend.lastRequest('POST', '/v1/invoices');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(requestBody(request), {
      'customerId': 'c1',
      'invoiceDate': '2026-12-06',
      'dueDate': null,
      'lines': [
        {'productId': 'p1', 'quantity': '2', 'discountPercent': '10', 'taxRate': '18', 'unit': null, 'unitPrice': 5000},
      ],
      'charges': [
        {'amount': 300, 'label': 'Freight', 'type': 'OTHER'},
      ],
      'note': null,
    });

    // The invoice opens; the form starts again behind it.
    expect(data.invoices['i3']!['source'], 'ISSUED');
    expect(find.text('SH2612-00001'), findsOneWidget);
    expect(find.textContaining('Issued in DispatchPay'), findsOneWidget);
  });

  testWidgets('a dispatch invoiced on confirming is not linked by hand', (tester) async {
    final data = FakeReceivables()..addPricePendingInvoice();
    await openAt(tester, '/f/dispatches', data: data);
    await openDispatch(tester, 'Dispatched');
    await reveal(tester, find.textContaining('SH2612-00003'));
    expect(find.text('Link invoice'), findsNothing);
  });

  testWidgets('a credit note built from a return shows the goods and its prices can change', (tester) async {
    final data = FakeReceivables()..addReturnCredit();
    final (h, _) = await openAt(tester, AppFeature.creditNotes.path, data: data);
    await reveal(tester, find.textContaining('CN-000001').first);
    await tester.tap(find.textContaining('CN-000001').first);
    await tester.pumpAndSettle();
    expect(find.textContaining('Goods returned · Built from a return'), findsOneWidget);
    await reveal(tester, find.text('2 PCS · Price per PCS ₹9.00'));

    await tapVisible(tester, find.text('Change prices'));
    await enter(tester, 'Price per PCS', '8');
    await tapVisible(tester, find.text('Save'));
    expect(requestBody(h.backend.lastRequest('PATCH', '/v1/credit-notes/cn1')), {
      'version': 0,
      'lines': [
        {'creditNoteLineId': 'cl1', 'unitPrice': 800},
      ],
    });
    expect(find.text('Prices changed'), findsOneWidget);
    expect(find.text('₹16.00'), findsWidgets);
  });

  testWidgets('a return shows the credit note built for it instead of offering one', (tester) async {
    final data = FakeReceivables()..addReturnCredit();
    await openAt(tester, '/f/dispatches', data: data);
    await openDispatch(tester, 'Dispatched');
    await tester.tap(find.text('Record return'));
    await tester.pumpAndSettle();
    await enter(tester, 'Lux soap', '1');
    await choose(tester, find.byType(DropdownButtonFormField<String>), 'Needed');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Record return'));
    expect(find.text('RET-000001'), findsOneWidget);

    await tester.pump(const Duration(seconds: 5));
    await tester.pumpAndSettle();
    await reveal(tester, find.text('A credit note was built for these goods'));
    expect(find.text('New credit note'), findsNothing);
    await tester.tap(find.text('A credit note was built for these goods'));
    await tester.pumpAndSettle();
    expect(find.text('Returned goods'), findsOneWidget);
  });
}
