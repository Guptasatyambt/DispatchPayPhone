import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/api/generated/clients/m02_audit_client.dart';
import 'package:dispatchpay/core/api/generated/models/audit_change.dart';
import 'package:dispatchpay/core/api/generated/models/audit_event_view.dart';
import 'package:dispatchpay/core/format/local_date.dart';
import 'package:dispatchpay/core/l10n/generated/app_localizations.dart';
import 'package:dispatchpay/features/audit/data/audit_repository.dart';
import 'package:dispatchpay/features/audit/presentation/audit_texts.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../master_data/master_data_test.dart' show FakeMasterData;
import '../orders/orders_test.dart' show reveal;

/// The audit history of one business, in memory, newest first.
class FakeAudit {
  final events = <Map<String, Object?>>[
    _event(
      'e1',
      action: 'order.confirm',
      type: 'sales_order',
      resource: 'o1',
      actor: 'm-b1',
      at: '2026-12-06T09:30:00Z',
      changes: {
        'number': {'before': null, 'after': 'SO-000123'},
        'status': {'before': 'DRAFT', 'after': 'CONFIRMED'},
      },
    ),
    _event(
      'e2',
      action: 'product.update',
      type: 'product',
      resource: 'p1',
      actor: 'w1',
      source: 'VOICE',
      at: '2026-12-05T08:00:00Z',
      changes: {
        'price': {'before': 25000, 'after': 26000},
      },
    ),
    _event(
      'e3',
      action: 'product.create',
      type: 'product',
      resource: 'p1',
      actorType: 'SYSTEM',
      initiator: 'w1',
      source: 'IMPORT',
      at: '2026-12-01T08:00:00Z',
    ),
  ];

  static Map<String, Object?> _event(
    String id, {
    required String action,
    required String type,
    required String resource,
    required String at,
    String? actor,
    String actorType = 'USER',
    String? initiator,
    String source = 'MANUAL',
    Map<String, Object?> changes = const {},
  }) => {
    'id': id,
    'occurredAt': at,
    'actorType': actorType,
    'actorMembershipId': ?actor,
    'initiatorMembershipId': ?initiator,
    'source': source,
    'action': action,
    'resourceType': type,
    'resourceId': resource,
    'changes': changes,
    'correlationId': 'cid-$id',
  };

  /// Adds [count] edits of product p1, older than the others.
  void addProductEdits(int count) {
    for (var i = 0; i < count; i++) {
      events.add(
        _event(
          'x$i',
          action: 'product.update',
          type: 'product',
          resource: 'p1',
          actor: 'm-b1',
          at: '2026-11-0${i + 1}T08:00:00Z',
        ),
      );
    }
  }

  Future<FakeResponse?> handle(RequestOptions o) async {
    switch ((o.method, o.path)) {
      case ('GET', '/v1/audit-events'):
        final q = o.queryParameters;
        final matching = [
          for (final e in events)
            if ((q['resourceType'] == null || q['resourceType'] == e['resourceType']) &&
                (q['resourceId'] == null || q['resourceId'] == e['resourceId']))
              e,
        ];
        final page = q['page'] as int? ?? 0;
        final size = q['size'] as int? ?? 20;
        return FakeResponse(200, {
          'items': matching.skip(page * size).take(size).toList(),
          'page': page,
          'size': size,
          'totalElements': matching.length,
          'totalPages': (matching.length / size).ceil(),
        });
      case ('GET', '/v1/iam/workers'):
        return const FakeResponse(200, {
          'items': [
            {'membershipId': 'w1', 'email': 'ravi@example.com', 'status': 'ACTIVE'},
          ],
          'page': 0,
          'size': 100,
          'totalElements': 1,
          'totalPages': 1,
        });
    }
    return null;
  }
}

Future<(AppHarness, FakeAudit)> openAt(
  WidgetTester tester,
  String path, {
  String role = 'OWNER',
  List<String> permissions = const [],
  FakeAudit? audit,
}) async {
  audit ??= FakeAudit();
  final data = FakeMasterData();
  final backend = FakeBackend(
    memberships: [membership('b1', 'Sharma Traders', role: role)],
    workerPermissions: {'b1': permissions},
  )..onRequest = (o) async => await audit!.handle(o) ?? await data.handle(o);
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  h.container.read(routerProvider).go(path);
  await tester.pumpAndSettle();
  return (h, audit);
}

Future<void> openProduct(WidgetTester tester) async {
  await tester.tap(find.text('TEA-500 · Tata · 500 g · per PCS'));
  await tester.pumpAndSettle();
}

void main() {
  group('Activity history', () {
    testWidgets('says who changed what, how and when', (tester) async {
      await openAt(tester, '/f/audit');
      expect(find.text('Order SO-000123: Confirmed'), findsOneWidget);
      expect(find.textContaining('You · '), findsOneWidget);
      expect(find.text('Product: Edited'), findsOneWidget);
      // Their own edit, and the import they started.
      expect(find.textContaining('ravi@example.com · '), findsNWidgets(2));
      expect(find.text('Product: Created'), findsOneWidget);
      expect(find.textContaining('Automatic, for ravi@example.com · '), findsOneWidget);
      expect(find.byIcon(Icons.mic_none_outlined), findsOneWidget);
    });

    testWidgets('details show each field before and after, and the record history', (tester) async {
      final (h, _) = await openAt(tester, '/f/audit');
      await tester.tap(find.text('Order SO-000123: Confirmed'));
      await tester.pumpAndSettle();
      expect(find.text('In the app'), findsOneWidget);
      expect(find.text('Status'), findsOneWidget);
      expect(find.text('DRAFT → CONFIRMED'), findsOneWidget);
      expect(find.text('(none) → SO-000123'), findsOneWidget);
      await tester.scrollUntilVisible(find.text('Reference: cid-e1'), 100, scrollable: find.byType(Scrollable).last);

      await tester.tap(find.text('All changes to this record'));
      await tester.pumpAndSettle();
      expect(h.backend.lastRequest('GET', '/v1/audit-events').queryParameters['resourceId'], 'o1');
      expect(find.text('Order SO-000123: Confirmed'), findsOneWidget);
      expect(find.text('Product: Edited'), findsNothing);
    });

    testWidgets('filters by kind of record, including kinds seen in the history', (tester) async {
      final (h, _) = await openAt(tester, '/f/audit');
      await tester.ensureVisible(find.widgetWithText(ChoiceChip, 'Product'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ChoiceChip, 'Product'));
      await tester.pumpAndSettle();
      expect(h.backend.lastRequest('GET', '/v1/audit-events').queryParameters['resourceType'], 'product');
      expect(find.text('Order SO-000123: Confirmed'), findsNothing);
      expect(find.text('Product: Edited'), findsOneWidget);

      await tester.ensureVisible(find.widgetWithText(ChoiceChip, 'Order'));
      await tester.pumpAndSettle();
      await tester.tap(find.widgetWithText(ChoiceChip, 'Order'));
      await tester.pumpAndSettle();
      expect(h.backend.lastRequest('GET', '/v1/audit-events').queryParameters['resourceType'], 'sales_order');
      expect(find.text('Order SO-000123: Confirmed'), findsOneWidget);
    });

    testWidgets('a worker sees their own changes as theirs and others as a team member', (tester) async {
      final (h, _) = await openAt(tester, '/f/audit', role: 'WORKER', permissions: ['AUDIT_READ']);
      expect(find.textContaining('You · '), findsOneWidget);
      expect(find.textContaining('A team member · '), findsNWidgets(2));
      expect(h.backend.requests.where((r) => r.path == '/v1/iam/workers'), isEmpty);
    });
  });

  group('Activity on a record', () {
    testWidgets('a product shows its latest changes', (tester) async {
      final (h, _) = await openAt(tester, '/f/products');
      await openProduct(tester);
      await reveal(tester, find.text('Activity'));
      final request = h.backend.lastRequest('GET', '/v1/audit-events');
      expect(request.queryParameters['resourceId'], 'p1');
      expect(request.queryParameters['size'], recordActivitySize);
      expect(find.text('Product: Edited'), findsOneWidget);
      expect(find.text('Product: Created'), findsOneWidget);
      expect(find.text('See all activity'), findsNothing);
    });

    testWidgets('a long history links to all of it', (tester) async {
      final audit = FakeAudit()..addProductEdits(5);
      await openAt(tester, '/f/products', audit: audit);
      await openProduct(tester);
      await reveal(tester, find.text('See all activity'));
      await tester.tap(find.text('See all activity'));
      await tester.pumpAndSettle();
      expect(find.text('Assam Tea'), findsOneWidget); // the page title
      expect(find.text('Product: Edited'), findsNWidgets(6));
    });

    testWidgets('is hidden from members who may not read the history', (tester) async {
      final (h, _) = await openAt(tester, '/f/products', role: 'WORKER', permissions: ['PRODUCT_READ']);
      await openProduct(tester);
      await tester.drag(find.byType(Scrollable).first, const Offset(0, -2000));
      await tester.pumpAndSettle();
      expect(find.text('Activity'), findsNothing);
      expect(h.backend.requests.where((r) => r.path == '/v1/audit-events'), isEmpty);
    });
  });

  group('Texts', () {
    final l10n = lookupAppLocalizations(const Locale('en'));

    test('known actions read as phrases; unknown ones by their last word or as named', () {
      expect(actionLabel(l10n, 'iam.worker.permissions.replace'), 'Permissions changed');
      expect(actionLabel(l10n, 'credit-note.approve'), 'Approved');
      expect(actionLabel(l10n, 'product.alias.add'), 'Other name added');
      expect(actionLabel(l10n, 'something.strange'), 'something.strange');
    });

    test('unknown kinds of record are spelled out', () {
      expect(resourceLabel(l10n, 'sales_return'), 'Return');
      expect(resourceLabel(l10n, 'bank_credit'), 'Bank credit');
      expect(fieldLabel('unitPrice'), 'Unit price');
    });

    test('values show plainly', () {
      expect(valueText(null, '-'), '-');
      expect(valueText('', '-'), '-');
      expect(valueText(26000, '-'), '26000');
      expect(valueText(['a', 'b'], '-'), '["a","b"]');
    });

    test('a record name comes from the change when it has one', () {
      const event = AuditEventView(
        changes: {'name': AuditChange(before: 'Old', after: 'Assam Tea')},
      );
      expect(recordName(event), 'Assam Tea');
      expect(recordName(const AuditEventView()), isNull);
    });
  });

  test('a period covers whole days on the phone, the last one included', () async {
    final adapter = FakeAdapter(
      (_) async => const FakeResponse(200, {'items': <Object?>[], 'page': 0, 'size': 30, 'totalPages': 0}),
    );
    final dio = Dio(BaseOptions(baseUrl: 'https://api.example.com'))..httpClientAdapter = adapter;
    await AuditRepository(M02AuditClient(dio)).events(null, from: LocalDate(2026, 12, 1), to: LocalDate(2026, 12, 6));
    final q = adapter.requests.single.queryParameters;
    expect(q['from'], DateTime(2026, 12, 1).toUtc().toIso8601String());
    expect(q['to'], DateTime(2026, 12, 7).toUtc().toIso8601String());
  });
}
