import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/features/imports/data/import_repository.dart';
import 'package:dispatchpay/features/payments/data/payments_repository.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../audit/audit_test.dart' show FakeAudit;
import '../master_data/master_data_test.dart' show FakeMasterData;
import '../receivables/receivables_test.dart' show FakeReceivables;

const proofUrl = 'https://storage.example.com/proofs/b1/pf1.png?sig=abc';

/// Claims, cash, cheques and bank credits of one business, in memory.
class FakePayments {
  final claims = <String, Map<String, Object?>>{};
  final cash = <String, Map<String, Object?>>{};
  final cheques = <String, Map<String, Object?>>{};
  final credits = <String, Map<String, Object?>>{
    'bc1': {
      'id': 'bc1',
      'number': 'BC-000001',
      'amount': 250000,
      'reference': 'UTR123',
      'description': 'NEFT SHARMA STORES',
      'txnDate': '2026-12-05',
      'status': 'UNASSIGNED',
      'bankAccount': {'id': 'ba1', 'name': 'Current', 'accountLast4': '1234'},
      'version': 0,
    },
  };

  static const _customer = {'id': 'c1', 'name': 'Ravi Stores'};

  static List<Map<String, Object?>> _allocations(Object? requested) => [
    for (final a in (requested as List<Object?>? ?? const []).cast<Map<String, Object?>>())
      {
        'id': 'al-${a['invoiceId']}',
        'invoiceId': a['invoiceId'],
        'invoiceNumber': a['invoiceId'] == 'i1' ? 'INV-101' : null,
        'amount': a['amount'],
        'allocatedOn': '2026-12-06',
        'status': 'ACTIVE',
      },
  ];

  static int _sum(List<Map<String, Object?>> allocations) =>
      allocations.fold(0, (sum, a) => sum + (a['amount']! as int));

  static FakeResponse _list(Iterable<Map<String, Object?>> items) =>
      FakeResponse(200, {'items': items.toList().reversed.toList(), 'nextCursor': null});

  Future<FakeResponse?> handle(RequestOptions o) async {
    final q = o.queryParameters;
    final path = o.path;
    final segments = path.split('/');
    final id = segments.length > 3 ? segments[3] : null;
    final action = segments.length > 4 ? segments[4] : null;
    bool matches(Map<String, Object?> v) => q['status'] == null || q['status'] == v['status'];

    switch ((o.method, segments.take(3).join('/'), action)) {
      // Claims and proofs
      case ('GET', '/v1/payment-claims', null) when id == null:
        return _list(claims.values.where((c) => matches(c) && (q['method'] == null || q['method'] == c['method'])));
      case ('POST', '/v1/payment-claims', null) when id == null:
        final body = requestBody(o);
        final claim = {
          'id': 'pc${claims.length + 1}',
          'number': 'PC-00000${claims.length + 1}',
          'customer': _customer,
          'method': body['method'],
          'amount': body['amount'],
          'reference': body['reference'],
          'paidOn': body['paidOn'],
          'status': 'SUBMITTED',
          'submittedByMembershipId': 'm-b1',
          'proofs': <Object>[],
          'version': 0,
        };
        claims[claim['id']! as String] = claim;
        return FakeResponse(201, claim);
      case ('GET', '/v1/payment-claims', null):
        return FakeResponse(200, claims[id]);
      case ('POST', '/v1/payment-claims', 'withdraw'):
        claims[id]!['status'] = 'WITHDRAWN';
        return FakeResponse(200, claims[id]);
      case ('POST', '/v1/payment-proofs', null):
        final body = requestBody(o);
        return FakeResponse(201, {
          'id': 'pf1',
          'claimId': body['claimId'],
          'fileName': body['fileName'],
          'status': 'AWAITING_UPLOAD',
          'upload': {
            'url': proofUrl,
            'method': 'PUT',
            'headers': {'Content-Type': body['contentType']},
          },
        });
      case ('POST', '/v1/payment-proofs', 'complete'):
        final proof = {'id': id, 'claimId': 'pc1', 'fileName': 'upi.png', 'status': 'AVAILABLE'};
        (claims['pc1']!['proofs']! as List<Object>).add(proof);
        return FakeResponse(200, proof);

      // Cash
      case ('GET', '/v1/cash-receipts', null) when id == null:
        return _list(cash.values.where(matches));
      case ('POST', '/v1/cash-receipts', null):
        final body = requestBody(o);
        final allocations = _allocations(body['allocations']);
        final receipt = {
          'id': 'cr${cash.length + 1}',
          'number': 'CR-00000${cash.length + 1}',
          'customer': _customer,
          'amount': body['amount'],
          'receivedOn': body['receivedOn'] ?? '2026-12-06',
          'receivedByMembershipId': 'm-b1',
          'status': 'SETTLED',
          'allocations': allocations,
          'allocatedAmount': _sum(allocations),
          'unappliedAmount': (body['amount']! as int) - _sum(allocations),
          'version': 0,
        };
        cash[receipt['id']! as String] = receipt;
        return FakeResponse(201, receipt);
      case ('GET', '/v1/cash-receipts', null):
        return FakeResponse(200, cash[id]);
      case ('POST', '/v1/cash-receipts', 'reverse'):
        cash[id]!
          ..['status'] = 'REVERSED'
          ..['reversal'] = {
            'reason': requestBody(o)['reason'],
            'reversedOn': '2026-12-06',
            'reversedByMembershipId': 'm-b1',
          };
        return FakeResponse(200, cash[id]);

      // Cheques
      case ('GET', '/v1/cheque-receipts', null) when id == null:
        return _list(cheques.values.where(matches));
      case ('POST', '/v1/cheque-receipts', null):
        final body = requestBody(o);
        final cheque = {
          'id': 'cq1',
          'number': 'CQ-000001',
          'customer': _customer,
          'amount': body['amount'],
          'chequeNumber': body['chequeNumber'],
          'chequeDate': body['chequeDate'],
          'bankName': body['bankName'],
          'receivedOn': '2026-12-06',
          'status': 'PENDING',
          'presentation': 1,
          'clearances': <Object>[],
          'returns': <Object>[],
          'version': 0,
        };
        cheques['cq1'] = cheque;
        return FakeResponse(201, cheque);
      case ('GET', '/v1/cheque-receipts', null):
        return FakeResponse(200, cheques[id]);
      case ('POST', '/v1/cheque-receipts', 'clear'):
        final body = requestBody(o);
        final cheque = cheques[id]!;
        cheque['status'] = 'CLEARED';
        (cheque['clearances']! as List<Object>).add({
          'presentation': cheque['presentation'],
          'bankReference': body['bankReference'],
          'clearedOn': '2026-12-06',
          'paymentStatus': 'SETTLED',
          'allocations': _allocations(body['allocations']),
        });
        return FakeResponse(200, cheque);
      case ('POST', '/v1/cheque-receipts', 'return'):
        final cheque = cheques[id]!;
        cheque['status'] = 'RETURNED';
        (cheque['returns']! as List<Object>).add({
          'presentation': cheque['presentation'],
          'reason': requestBody(o)['reason'],
          'returnedOn': '2026-12-07',
        });
        return FakeResponse(200, cheque);
      case ('POST', '/v1/cheque-receipts', 'represent'):
        final cheque = cheques[id]!;
        cheque
          ..['status'] = 'PENDING'
          ..['presentation'] = (cheque['presentation']! as int) + 1;
        return FakeResponse(200, cheque);

      // Bank
      case ('GET', '/v1/bank-accounts', null):
        return const FakeResponse(200, [
          {'id': 'ba1', 'name': 'Current', 'accountLast4': '1234', 'bankName': 'HDFC', 'archived': false},
        ]);
      case ('GET', '/v1/bank-credits', null) when id == null:
        return _list(credits.values.where(matches));
      case ('GET', '/v1/bank-credits', null):
        return FakeResponse(200, credits[id]);
      case ('POST', '/v1/bank-credits', 'assign'):
        credits[id]!
          ..['status'] = 'ASSIGNED'
          ..['customer'] = _customer;
        return FakeResponse(200, credits[id]);

      // All money
      case ('GET', '/v1/payments', null) when id == null:
        return const FakeResponse(200, {
          'items': [
            {
              'id': 'cq9',
              'source': 'CHEQUE',
              'number': 'CQ-000009',
              'customer': _customer,
              'amount': 500000,
              'date': '2026-12-04',
              'evidenceStatus': 'CLAIMED',
              'captureStatus': 'PENDING_CLEARANCE',
              'settlementStatus': 'UNSETTLED',
              'allocationStatus': 'UNALLOCATED',
            },
          ],
          'nextCursor': null,
        });
    }
    return null;
  }
}

class PaymentsHarness {
  PaymentsHarness(this.app, this.data, this.storage);

  final AppHarness app;
  final FakePayments data;
  final FakeAdapter storage;
}

Future<PaymentsHarness> openPayments(
  WidgetTester tester,
  AppFeature feature, {
  String role = 'OWNER',
  List<String> permissions = const [],
  FakePayments? data,
}) async {
  data ??= FakePayments();
  final master = FakeMasterData();
  final receivables = FakeReceivables();
  final audit = FakeAudit();
  final storage = FakeAdapter((_) async => const FakeResponse(200));
  final backend =
      FakeBackend(
          memberships: [membership('b1', 'Sharma Traders', role: role)],
          workerPermissions: {'b1': permissions},
        )
        ..onRequest = (o) async =>
            await data!.handle(o) ?? await audit.handle(o) ?? await receivables.handle(o) ?? await master.handle(o);
  final app = await pumpApp(
    tester,
    session: harnessSession(),
    selected: 'b1',
    backend: backend,
    overrides: [
      storageDioProvider.overrideWithValue(Dio()..httpClientAdapter = storage),
      proofPickerProvider.overrideWithValue(
        () async => PickedFile('upi.png', Uint8List.fromList(List.filled(10, 1)), 'image/png'),
      ),
    ],
  );
  app.container.read(routerProvider).go(feature.path);
  await tester.pumpAndSettle();
  return PaymentsHarness(app, data, storage);
}

/// Scrolls the page on top (not one under it) until [finder] is on screen.
Future<void> reveal(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 100, scrollable: find.byType(Scrollable).last, maxScrolls: 30);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
}

/// Taps, then lets requests answer and pages open (a request answered
/// between frames can leave pumpAndSettle with nothing scheduled).
Future<void> tapVisible(WidgetTester tester, Finder finder) async {
  await reveal(tester, finder);
  await tester.tap(finder);
  for (var i = 0; i < 5; i++) {
    await tester.pumpAndSettle();
    await tester.pump(const Duration(milliseconds: 50));
  }
}

Future<void> chooseCustomer(WidgetTester tester) async {
  await tapVisible(tester, find.text('Choose a customer'));
  await tester.tap(find.text('Ravi Stores').last);
  await tester.pumpAndSettle();
}

Future<void> enterField(WidgetTester tester, String label, String text) async {
  final field = find.widgetWithText(TextField, label);
  await reveal(tester, field);
  await tester.enterText(field, text);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a UPI claim needs its reference, and is only a claim', (tester) async {
    final h = await openPayments(tester, AppFeature.paymentClaims);
    await tester.tap(find.text('New claim'));
    await tester.pumpAndSettle();
    await chooseCustomer(tester);
    await enterField(tester, 'Amount', '1500');
    await tapVisible(tester, find.text('Submit claim'));
    expect(find.text('Enter the reference for this kind of payment.'), findsOneWidget);
    expect(h.app.backend.requests.where((r) => r.method == 'POST'), isEmpty);

    await enterField(tester, 'Reference (UTR or cheque number)', 'UTR777');
    await tapVisible(tester, find.text('Submit claim'));
    final request = h.app.backend.lastRequest('POST', '/v1/payment-claims');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(requestBody(request), containsPair('amount', 150000));
    expect(requestBody(request), containsPair('reference', 'UTR777'));
    expect(requestBody(request), containsPair('method', 'UPI'));
    // Opens the new claim, which says it is not money yet.
    expect(find.textContaining('This is only a claim.'), findsOneWidget);
  });

  testWidgets('a screenshot goes straight to storage, then the backend checks it', (tester) async {
    final data = FakePayments();
    data.claims['pc1'] = {
      'id': 'pc1',
      'number': 'PC-000001',
      'customer': FakePayments._customer,
      'method': 'UPI',
      'amount': 150000,
      'reference': 'UTR777',
      'status': 'SUBMITTED',
      'submittedByMembershipId': 'm-b1',
      'proofs': <Object>[],
    };
    final h = await openPayments(tester, AppFeature.paymentClaims, data: data);
    await tester.tap(find.text('Ravi Stores'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Add screenshot'));

    final upload = h.storage.requests.single;
    expect(upload.method, 'PUT');
    expect(upload.uri.toString(), proofUrl);
    expect(upload.headers.containsKey('Authorization'), isFalse);
    expect(h.app.backend.lastRequest('POST', '/v1/payment-proofs/pf1/complete'), isNotNull);
    expect(find.text('Screenshot added.'), findsOneWidget);
    await reveal(tester, find.text('upi.png'));
    expect(find.text('Ready'), findsOneWidget);
  });

  testWidgets('cash can be applied to invoices as it is recorded, and reversed with a reason', (tester) async {
    final h = await openPayments(tester, AppFeature.cashReceipts);
    await tester.tap(find.text('Record cash').last);
    await tester.pumpAndSettle();
    await chooseCustomer(tester);
    await enterField(tester, 'Amount', '500');
    await tapVisible(tester, find.text('Add invoice'));
    await tester.tap(find.text('INV-101').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('left to apply later'), findsNothing); // all 500 applied
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Record cash'));

    final body = requestBody(h.app.backend.lastRequest('POST', '/v1/cash-receipts'));
    expect(body['amount'], 50000);
    expect(body['allocations'], [
      {'invoiceId': 'i1', 'amount': 50000},
    ]);
    await tester.pumpAndSettle();
    await reveal(tester, find.text('INV-101'));

    await tester.tap(find.text('Reverse').last);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Reverse').last);
    await tester.pumpAndSettle();
    expect(find.text('Enter a reason.'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Reason').last, 'Counted twice');
    await tester.tap(find.widgetWithText(FilledButton, 'Reverse').last);
    await tester.pumpAndSettle();
    expect(requestBody(h.app.backend.lastRequest('POST', '/v1/cash-receipts/cr1/reverse')), {
      'reason': 'Counted twice',
    });
    expect(find.text('Cash receipt reversed.'), findsOneWidget);
  });

  testWidgets('a cheque is cleared, comes back, and is presented again', (tester) async {
    final h = await openPayments(tester, AppFeature.cheques);
    await tester.tap(find.text('Record cheque').last);
    await tester.pumpAndSettle();
    await chooseCustomer(tester);
    await enterField(tester, 'Amount', '2000');
    await enterField(tester, 'Cheque number', '12345');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Record cheque'));
    expect(find.text('Enter the 6-digit cheque number.'), findsOneWidget);
    expect(find.text('Choose the date on the cheque.'), findsOneWidget);

    await enterField(tester, 'Cheque number', '123456');
    await tapVisible(tester, find.text('Cheque date'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Record cheque'));
    expect(
      requestBody(h.app.backend.lastRequest('POST', '/v1/cheque-receipts')),
      containsPair('chequeNumber', '123456'),
    );
    expect(find.textContaining('Waiting for the bank.'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Clear'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Clear'));
    expect(find.text("Enter the bank's reference for the credit."), findsOneWidget);
    await enterField(tester, 'Bank reference', 'CHQ-CLR-1');
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Clear'));
    final clear = requestBody(h.app.backend.lastRequest('POST', '/v1/cheque-receipts/cq1/clear'));
    expect(clear['bankReference'], 'CHQ-CLR-1');
    expect(clear['allocations'], isNull);
    await reveal(tester, find.text('Cleared (time 1)'));
    expect(find.text('Cleared (time 1)'), findsOneWidget);

    await tester.tap(find.widgetWithText(OutlinedButton, 'Returned'));
    await tester.pumpAndSettle();
    expect(find.textContaining('after clearing it'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Reason').last, 'Insufficient funds');
    await tester.tap(find.widgetWithText(FilledButton, 'Returned').last);
    await tester.pumpAndSettle();
    expect(h.data.cheques['cq1']!['status'], 'RETURNED');

    await tester.tap(find.widgetWithText(FilledButton, 'Present again'));
    await tester.pumpAndSettle();
    expect(
      h.app.backend.lastRequest('POST', '/v1/cheque-receipts/cq1/represent').headers['Idempotency-Key'],
      isNotNull,
    );
    expect(find.text('Cheque is pending again.'), findsOneWidget);
    await reveal(tester, find.text('Times presented'));
  });

  testWidgets('an unassigned bank credit is given to a customer', (tester) async {
    final h = await openPayments(tester, AppFeature.bank);
    expect(find.text('No bank credits here.'), findsOneWidget); // none need review
    await tester.tap(find.widgetWithText(ChoiceChip, 'No customer yet'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('NEFT SHARMA STORES'));
    await tester.pumpAndSettle();
    expect(find.text('Current ••1234'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Give to customer'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Give to customer'));
    expect(find.text('Choose a customer.'), findsOneWidget);
    await chooseCustomer(tester);
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Give to customer'));
    final request = h.app.backend.lastRequest('POST', '/v1/bank-credits/bc1/assign');
    expect(requestBody(request), containsPair('customerId', 'c1'));
    expect(requestBody(request)['claimId'], isNull);
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(find.text('Given to the customer.'), findsOneWidget);
    expect(find.text('Given to customer'), findsOneWidget); // the new status
  });

  testWidgets('the money list keeps claimed, received, settled and applied apart', (tester) async {
    final h = await openPayments(tester, AppFeature.payments);
    expect(find.text('Claimed'), findsOneWidget);
    expect(find.text('Awaiting clearance'), findsOneWidget);
    expect(find.text('Not settled'), findsWidgets);
    expect(find.text('Not applied'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Cheque'));
    await tester.pumpAndSettle();
    expect(h.app.backend.lastRequest('GET', '/v1/payments').queryParameters['source'], 'CHEQUE');

    await tester.tap(find.text('Settlement'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Reversed').last);
    await tester.pumpAndSettle();
    final query = h.app.backend.lastRequest('GET', '/v1/payments').queryParameters;
    expect(query['settlement'], 'REVERSED');
    expect(query['source'], 'CHEQUE');
  });

  testWidgets('a worker who only submits claims cannot see cash receipts', (tester) async {
    await openPayments(
      tester,
      AppFeature.cashReceipts,
      role: 'WORKER',
      permissions: ['PAYMENT_CLAIM_SUBMIT', 'CUSTOMER_READ'],
    );
    expect(find.textContaining("You don't have permission"), findsOneWidget);
    expect(find.text('Record cash'), findsNothing);
  });
}
