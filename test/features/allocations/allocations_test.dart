import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/core/l10n/generated/app_localizations.dart';
import 'package:dispatchpay/features/receivables/presentation/receivable_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../audit/audit_test.dart' show FakeAudit;
import '../master_data/master_data_test.dart' show FakeMasterData;
import '../payments/payments_test.dart' show reveal, tapVisible;
import '../receivables/receivables_test.dart' show FakeReceivables;

/// One cash receipt of ₹1,000 waiting to be applied, its suggestions and
/// the allocations made from it.
class FakeAllocations {
  int unapplied = 100000;
  final decisions = <Map<String, Object?>>[];
  final allocations = <String, Map<String, Object?>>{};

  /// When set, the next approval answers as if someone else applied the money first.
  bool takenNext = false;

  static const _customer = {'id': 'c1', 'name': 'Ravi Stores'};

  Map<String, Object?> get _item => {
    'id': 'cr1',
    'source': 'CASH_RECEIPT',
    'number': 'CR-000001',
    'customer': _customer,
    'amount': 100000,
    'date': '2026-12-06',
    'allocatable': true,
    'allocatedAmount': 100000 - unapplied,
    'unappliedAmount': unapplied,
    'evidenceStatus': 'VERIFIED',
    'captureStatus': 'RECEIVED',
    'settlementStatus': 'SETTLED',
    'allocationStatus': unapplied == 100000 ? 'UNALLOCATED' : (unapplied == 0 ? 'FULL' : 'PARTIAL'),
  };

  Map<String, Object?> _allocation(String invoiceId, int amount, String source) {
    final id = 'al${allocations.length + 1}';
    return allocations[id] = {
      'id': id,
      'customer': _customer,
      'invoiceId': invoiceId,
      'invoiceNumber': invoiceId == 'i1' ? 'INV-101' : null,
      'fromId': 'cr1',
      'fromType': 'PAYMENT',
      'kind': 'CASH',
      'number': 'CR-000001',
      'amount': amount,
      'allocatedOn': '2026-12-06',
      'source': source,
      'status': 'ACTIVE',
      'createdByMembershipId': 'm-b1',
    };
  }

  Future<FakeResponse?> handle(RequestOptions o) async {
    switch ((o.method, o.path)) {
      case ('GET', '/v1/payments'):
        return FakeResponse(200, {
          'items': [_item],
          'nextCursor': null,
        });
      case ('GET', '/v1/payments/cr1'):
        return FakeResponse(200, {'item': _item, 'settlements': <Object>[]});
      case ('GET', '/v1/payments/cr1/candidates'):
        return FakeResponse(200, {
          'id': 'cr1',
          'number': 'CR-000001',
          'customer': _customer,
          'amount': 100000,
          'allocatable': true,
          'allocatedAmount': 100000 - unapplied,
          'unappliedAmount': unapplied,
          'candidates': unapplied == 0
              ? <Object>[]
              : [
                  {
                    'invoiceId': 'i1',
                    'invoiceKind': 'INVOICE',
                    'invoiceNumber': 'INV-101',
                    'outstandingAmount': 68720,
                    'dueDate': '2026-12-16',
                    'strength': 'STRONG',
                    'rules': ['CLAIM_HINT', 'INVOICE_REFERENCE'],
                    'reasons': ['The claim names INV-101'],
                    'suggestedAmount': 68720,
                  },
                  {
                    'invoiceId': 'i2',
                    'invoiceKind': 'OPENING_BALANCE',
                    'outstandingAmount': 150000,
                    'strength': 'WEAK',
                    'rules': ['AMOUNT_EQUAL'],
                    'reasons': <Object>[],
                    'suggestedAmount': unapplied,
                  },
                ],
        });
      case ('GET', '/v1/payments/cr1/matching-decisions'):
        return FakeResponse(200, decisions);
      case ('POST', '/v1/payments/cr1/matching-decisions'):
        final body = requestBody(o);
        if (takenNext) {
          takenNext = false;
          unapplied = 0; // someone else applied it all
          return FakeResponse(409, problem(409, 'OVER_ALLOCATION'));
        }
        final approve = body['decision'] == 'APPROVE';
        final amount = body['amount'] as int? ?? 68720;
        if (approve) unapplied -= amount;
        final decision = {
          'id': 'd${decisions.length + 1}',
          'invoiceId': body['invoiceId'],
          'invoiceNumber': body['invoiceId'] == 'i1' ? 'INV-101' : null,
          'decision': approve ? 'APPROVED' : 'REJECTED',
          'amount': approve ? amount : null,
          'reason': body['reason'],
          'decidedByMembershipId': 'm-b1',
          'decidedAt': '2026-12-06T10:00:00Z',
          if (approve) 'allocation': _allocation(body['invoiceId']! as String, amount, 'MATCHING'),
        };
        decisions.add(decision);
        return FakeResponse(201, decision);
      case ('POST', '/v1/payments/cr1/allocations') || ('POST', '/v1/customer-advances/cr1/allocations'):
        final shares = (requestBody(o)['allocations']! as List<Object?>).cast<Map<String, Object?>>();
        final made = [for (final s in shares) _allocation(s['invoiceId']! as String, s['amount']! as int, 'MANUAL')];
        unapplied -= made.fold(0, (sum, a) => sum + (a['amount']! as int));
        return FakeResponse(201, {..._item, 'allocations': made});
      case ('GET', '/v1/allocations'):
        final status = o.queryParameters['status'];
        final invoiceId = o.queryParameters['invoiceId'];
        return FakeResponse(200, {
          'items': [
            for (final a in allocations.values.toList().reversed)
              if ((status == null || a['status'] == status) && (invoiceId == null || a['invoiceId'] == invoiceId)) a,
          ],
          'nextCursor': null,
        });
      case ('GET', '/v1/customer-advances'):
        return FakeResponse(200, {
          'items': [
            if (unapplied > 0)
              {
                'id': 'cr1',
                'type': 'PAYMENT',
                'kind': 'CASH',
                'number': 'CR-000001',
                'customer': _customer,
                'amount': 100000,
                'allocatedAmount': 100000 - unapplied,
                'unappliedAmount': unapplied,
                'date': '2026-12-06',
              },
          ],
          'nextCursor': null,
        });
    }
    final reverse = RegExp(r'^/v1/allocations/(al\d+)(/reverse)?$').firstMatch(o.path);
    if (reverse != null) {
      final a = allocations[reverse.group(1)]!;
      if (o.method == 'POST') {
        a
          ..['status'] = 'REVERSED'
          ..['reversal'] = {'reason': requestBody(o)['reason'], 'reversedOn': '2026-12-07'};
        unapplied += a['amount']! as int;
      }
      return FakeResponse(200, a);
    }
    return null;
  }
}

Future<(AppHarness, FakeAllocations)> openAt(
  WidgetTester tester,
  AppFeature feature, {
  String role = 'OWNER',
  List<String> permissions = const [],
  FakeAllocations? data,
}) async {
  data ??= FakeAllocations();
  final master = FakeMasterData();
  final receivables = FakeReceivables();
  final audit = FakeAudit();
  final backend =
      FakeBackend(
          memberships: [membership('b1', 'Sharma Traders', role: role)],
          workerPermissions: {'b1': permissions},
        )
        ..onRequest = (o) async =>
            await data!.handle(o) ?? await audit.handle(o) ?? await receivables.handle(o) ?? await master.handle(o);
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  h.container.read(routerProvider).go(feature.path);
  await tester.pumpAndSettle();
  return (h, data);
}

Future<void> openApply(WidgetTester tester) async {
  await tapVisible(tester, find.text('Ravi Stores'));
  await tapVisible(tester, find.widgetWithText(FilledButton, 'Apply to invoices'));
}

void main() {
  testWidgets('suggestions explain themselves; a weak one says so', (tester) async {
    await openAt(tester, AppFeature.payments);
    await openApply(tester);
    expect(find.text('Strong match'), findsOneWidget);
    expect(find.text('Customer named this invoice'), findsOneWidget);
    expect(find.text('Reference mentions this invoice'), findsOneWidget);
    await reveal(tester, find.text('Weak match'));
    expect(find.text('Same amount'), findsOneWidget);
    expect(find.textContaining('Only the amount matches'), findsOneWidget);
  });

  testWidgets('approving applies the edited amount and records the decision', (tester) async {
    final (h, data) = await openAt(tester, AppFeature.payments);
    await openApply(tester);
    await reveal(tester, find.widgetWithText(FilledButton, 'Apply').first);
    await tester.tap(find.widgetWithText(FilledButton, 'Apply').first);
    await tester.pumpAndSettle();
    expect(find.text('Apply to this invoice?'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Amount'), '800');
    await tester.tap(find.widgetWithText(FilledButton, 'Apply').last);
    await tester.pumpAndSettle();
    expect(find.text('At most ₹687.20.'), findsOneWidget);
    await tester.enterText(find.widgetWithText(TextField, 'Amount'), '500');
    await tester.tap(find.widgetWithText(FilledButton, 'Apply').last);
    await tester.pumpAndSettle();

    final request = h.backend.lastRequest('POST', '/v1/payments/cr1/matching-decisions');
    expect(requestBody(request), containsPair('decision', 'APPROVE'));
    expect(requestBody(request), containsPair('amount', 50000));
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(data.unapplied, 50000);
    expect(find.text('Applied to the invoice.'), findsOneWidget);
    await reveal(tester, find.text('Applied to INV-101'));
  });

  testWidgets('rejecting a suggestion needs a reason', (tester) async {
    final (h, _) = await openAt(tester, AppFeature.payments);
    await openApply(tester);
    await reveal(tester, find.text('Not this one').first);
    await tester.tap(find.text('Not this one').first);
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Reason').last, 'Customer paid INV-099');
    await tester.tap(find.widgetWithText(FilledButton, 'Not this one').last);
    await tester.pumpAndSettle();
    final body = requestBody(h.backend.lastRequest('POST', '/v1/payments/cr1/matching-decisions'));
    expect(body['decision'], 'REJECT');
    expect(body['reason'], 'Customer paid INV-099');
  });

  testWidgets('if someone else applied the money first, the screen explains and refreshes', (tester) async {
    final (h, data) = await openAt(tester, AppFeature.payments);
    await openApply(tester);
    data.takenNext = true;
    await reveal(tester, find.widgetWithText(FilledButton, 'Apply').first);
    await tester.tap(find.widgetWithText(FilledButton, 'Apply').first);
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Apply').last);
    await tester.pumpAndSettle();
    expect(find.textContaining('more than is left to apply'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(h.backend.requests.where((r) => r.path == '/v1/payments/cr1/candidates'), hasLength(2));
    expect(find.text('All of this money is applied.'), findsOneWidget);
    expect(find.text('Strong match'), findsNothing);
    expect(data.allocations, isEmpty);
  });

  testWidgets('applies by hand across invoices, never more than is left', (tester) async {
    final (h, data) = await openAt(tester, AppFeature.payments);
    await openApply(tester);
    await tester.tap(find.text('Apply by hand'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Apply'));
    expect(find.text('Add at least one invoice.'), findsOneWidget);

    await tapVisible(tester, find.text('Add invoice'));
    await tester.tap(find.text('INV-101').last);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Add invoice'));
    await tester.tap(find.text('Opening balance').last);
    await tester.pumpAndSettle();
    // INV-101 takes its whole ₹687.20; the opening balance gets what is left.
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Apply'));
    final body = requestBody(h.backend.lastRequest('POST', '/v1/payments/cr1/allocations'));
    expect(body['allocations'], [
      {'invoiceId': 'i1', 'amount': 68720},
      {'invoiceId': 'i2', 'amount': 31280},
    ]);
    expect(data.unapplied, 0);
    expect(find.text('All of this money is applied.'), findsOneWidget);
  });

  testWidgets('an allocation is taken back with a reason', (tester) async {
    final data = FakeAllocations();
    data
      ..unapplied = 31280
      .._allocation('i1', 68720, 'RECEIPT');
    final (h, _) = await openAt(tester, AppFeature.allocations, data: data);
    expect(find.text('Ravi Stores · INV-101'), findsOneWidget);
    await tester.tap(find.text('Ravi Stores · INV-101'));
    await tester.pumpAndSettle();
    expect(find.text('While recording the money'), findsOneWidget);
    await tester.tap(find.widgetWithText(OutlinedButton, 'Take back'));
    await tester.pumpAndSettle();
    await tester.enterText(find.widgetWithText(TextField, 'Reason').last, 'Wrong invoice');
    await tester.tap(find.widgetWithText(FilledButton, 'Take back'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/allocations/al1/reverse')), {'reason': 'Wrong invoice'});
    expect(find.text('Taken back.'), findsOneWidget);
    expect(data.unapplied, 100000);
  });

  testWidgets('an advance is applied from the advances list', (tester) async {
    final (h, _) = await openAt(tester, AppFeature.allocations);
    await tester.tap(find.text('Advances'));
    await tester.pumpAndSettle();
    expect(find.text('of ₹1,000.00'), findsOneWidget);
    await tester.tap(find.text('Ravi Stores'));
    await tester.pumpAndSettle();
    await tapVisible(tester, find.text('Add invoice'));
    await tester.tap(find.text('INV-101').last);
    await tester.pumpAndSettle();
    await tapVisible(tester, find.widgetWithText(FilledButton, 'Apply'));
    expect(
      h.backend.lastRequest('POST', '/v1/customer-advances/cr1/allocations').headers['Idempotency-Key'],
      isNotNull,
    );
    expect(find.text('Nothing applied here.'), findsNothing);
  });

  testWidgets('a reader sees suggestions but cannot apply them', (tester) async {
    await openAt(
      tester,
      AppFeature.payments,
      role: 'WORKER',
      permissions: ['PAYMENT_READ', 'CUSTOMER_READ', 'INVOICE_READ'],
    );
    await openApply(tester);
    expect(find.text('Strong match'), findsOneWidget);
    expect(find.widgetWithText(FilledButton, 'Apply'), findsNothing);
    expect(find.text('Not this one'), findsNothing);
    expect(find.text('Apply by hand'), findsNothing);
  });

  test('statement entries for money received read plainly and open the money', () {
    final l10n = lookupAppLocalizations(const Locale('en'));
    expect(statementTypeLabel(l10n, 'CASH_RECEIPT'), 'Cash');
    expect(statementTypeLabel(l10n, 'CHEQUE_RECEIPT'), 'Cheque');
    expect(statementTypeLabel(l10n, 'BANK_CREDIT_RECEIPT'), 'Bank credit');
    expect(statementTypeLabel(l10n, 'CHEQUE_RECEIPT_REVERSAL'), 'Payment reversed');
    expect(isReceiptEntry('CASH_RECEIPT_REVERSAL'), isTrue);
    expect(isReceiptEntry('INVOICE'), isFalse);
  });
}
