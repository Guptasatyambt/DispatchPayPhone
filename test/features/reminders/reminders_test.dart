import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/features/reminders/presentation/rule_form_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../master_data/master_data_test.dart' show FakeMasterData, field;
import '../orders/orders_test.dart' show reveal, tapVisible;

/// The reminder endpoints of one business, in memory, over the customers of [FakeMasterData].
class FakeReminders {
  final master = FakeMasterData();
  final rules = <Map<String, Object?>>[
    {
      'id': 'r1',
      'name': 'Due reminders',
      'offsets': [-3, 0, 7],
      'templateId': '1207161234567890123',
      'minAmount': 50000,
      'active': true,
      'version': 0,
    },
  ];
  Map<String, Object?> settings = {'quietStart': '21:00:00', 'quietEnd': '09:00:00'};
  Map<String, Object?> consent = {
    'customerId': 'c1',
    'customerName': 'Sharma Stores',
    'hasPhone': true,
    'consent': 'NONE',
  };
  final deliveries = <Map<String, Object?>>[
    {
      'id': 'd1',
      'ruleId': 'r1',
      'ruleName': 'Due reminders',
      'invoiceId': 'i1',
      'invoiceNumber': 'SH2612-00004',
      'customerId': 'c1',
      'customerName': 'Sharma Stores',
      'phone': '9812345678',
      'offsetDays': 7,
      'plannedFor': '2026-12-05',
      'status': 'DEAD',
      'attempts': 2,
      'providerStatus': 'HTTP_503',
      'lastError': 'busy',
      'attemptLog': [
        {'attempt': 1, 'outcome': 'RETRYABLE', 'providerStatus': 'HTTP_503', 'error': 'busy'},
        {'attempt': 2, 'outcome': 'FAILED', 'providerStatus': 'HTTP_503', 'error': 'busy'},
      ],
    },
    {
      'id': 'd2',
      'ruleId': 'r1',
      'ruleName': 'Due reminders',
      'invoiceNumber': 'SH2612-00005',
      'customerId': 'c1',
      'customerName': 'Sharma Stores',
      'offsetDays': -3,
      'plannedFor': '2026-12-06',
      'status': 'HELD',
      'reason': 'QUIET_HOURS',
      'attempts': 0,
      'attemptLog': <Object?>[],
    },
  ];
  bool conflictNext = false;

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    switch ((o.method, o.path)) {
      case ('GET', '/v1/reminder-rules'):
        return FakeResponse(200, rules);
      case ('POST', '/v1/reminder-rules'):
        final rule = {...requestBody(o), 'id': 'r${rules.length + 1}', 'version': 0};
        rules.add(rule);
        return FakeResponse(201, rule);
      case ('GET', '/v1/reminder-settings'):
        return FakeResponse(200, settings);
      case ('PUT', '/v1/reminder-settings'):
        final body = requestBody(o);
        settings = {'quietStart': '${body['quietStart']}:00', 'quietEnd': '${body['quietEnd']}:00'};
        return FakeResponse(200, settings);
      case ('GET', '/v1/customers/c1/sms-consent'):
        return FakeResponse(200, consent);
      case ('PUT', '/v1/customers/c1/sms-consent'):
        final body = requestBody(o);
        consent = {
          ...consent,
          'consent': body['consent'],
          'source': body['source'],
          'note': body['note'],
          'recordedAt': '2026-12-06T10:00:00Z',
        };
        return FakeResponse(200, consent);
      case ('GET', '/v1/notifications') when o.queryParameters['channel'] == 'SMS':
        final status = o.queryParameters['status'];
        return FakeResponse(200, {
          'channel': 'SMS',
          'deliveries': [
            for (final d in deliveries)
              if (status == null || d['status'] == status) d,
          ],
          'nextCursor': null,
        });
    }
    if (o.method == 'PATCH' && segments.length == 3 && segments[1] == 'reminder-rules') {
      final rule = rules.firstWhere((r) => r['id'] == segments[2]);
      final body = requestBody(o);
      if (conflictNext || body['version'] != rule['version']) {
        conflictNext = false;
        return FakeResponse(409, problem(409, 'VERSION_CONFLICT'));
      }
      rule
        ..addAll({...body}..remove('version'))
        ..['version'] = (rule['version']! as int) + 1;
      return FakeResponse(200, rule);
    }
    return master.handle(o);
  }
}

Future<(AppHarness, FakeReminders)> openWith(
  WidgetTester tester,
  String path, {
  String role = 'OWNER',
  List<String> permissions = const [],
}) async {
  final data = FakeReminders();
  final backend = FakeBackend(
    memberships: [membership('b1', 'Sharma Traders', role: role)],
    workerPermissions: {'b1': permissions},
  )..onRequest = data.handle;
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  h.container.read(routerProvider).go(path);
  await tester.pumpAndSettle();
  return (h, data);
}

Future<void> openSharma(WidgetTester tester) async {
  await tester.tap(find.text('Sharma Stores'));
  await tester.pumpAndSettle();
  await reveal(tester, find.text('SMS reminders'));
}

void main() {
  test('days from the due date are read, checked and sorted', () {
    expect(parseOffsets('7, -3,0'), [-3, 0, 7]);
    expect(parseOffsets('−3 0 +7 7'), [-3, 0, 7]);
    expect(parseOffsets(''), isNull);
    expect(parseOffsets('-31'), isNull);
    expect(parseOffsets('366'), isNull);
    expect(parseOffsets('1.5'), isNull);
    expect(parseOffsets('1,2,3,4,5,6,7,8,9,10,11'), isNull);
  });

  testWidgets('shows quiet hours and rules, and adds a rule', (tester) async {
    final (h, data) = await openWith(tester, AppFeature.reminders.path);
    expect(find.text('No reminders from 9:00 PM to 9:00 AM'), findsOneWidget);
    expect(find.text('Due reminders'), findsOneWidget);
    expect(
      find.text('3 days before, on the due date, 7 days after · Only when ₹500.00 or more is owed'),
      findsOneWidget,
    );
    expect(find.text('On'), findsOneWidget);

    await tester.tap(find.text('New rule'));
    await tester.pumpAndSettle();
    await tester.enterText(field('Name'), 'Late payers');
    // The days typed are read back in words.
    await tester.enterText(field('Days from the due date'), '30, 15');
    await tester.pump();
    expect(find.text('15 days after, 30 days after'), findsOneWidget);
    await tester.enterText(field('Days from the due date'), '15, 400');
    await tester.enterText(field('SMS template ID'), 'bad id!');
    await tapVisible(tester, find.text('Save'));
    expect(find.text('Enter 1 to 10 whole days from -30 to 365, separated by commas.'), findsOneWidget);
    expect(find.text('Use only letters, digits, dot, underscore and hyphen.'), findsOneWidget);
    expect(h.backend.requests.where((r) => r.method == 'POST'), isEmpty);

    await tester.enterText(field('Days from the due date'), '30, 15');
    await tester.enterText(field('SMS template ID'), '1207161234567890999');
    await tapVisible(tester, find.text('Save'));
    final request = h.backend.lastRequest('POST', '/v1/reminder-rules');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(requestBody(request), {
      'active': true,
      'minAmount': 1,
      'name': 'Late payers',
      'offsets': [15, 30],
      'templateId': '1207161234567890999',
    });
    await reveal(tester, find.text('Late payers'));
    expect(find.text('Late payers'), findsOneWidget);
    expect(data.rules, hasLength(2));
  });

  testWidgets('edits a rule at its version, sending every field, and explains a conflict', (tester) async {
    final (h, data) = await openWith(tester, AppFeature.reminders.path);
    await tester.tap(find.text('Due reminders'));
    await tester.pumpAndSettle();
    expect(tester.widget<TextField>(find.widgetWithText(TextField, 'Minimum amount owed')).controller!.text, '500.00');

    await tapVisible(tester, find.text('Send reminders for this rule'));
    data.conflictNext = true;
    await tapVisible(tester, find.text('Save'));
    expect(find.text('Someone else changed this record. Review the latest version and try again.'), findsOneWidget);

    await tapVisible(tester, find.text('Save'));
    final request = h.backend.lastRequest('PATCH', '/v1/reminder-rules/r1');
    expect(requestBody(request), {
      'active': false,
      'minAmount': 50000,
      'name': 'Due reminders',
      'offsets': [-3, 0, 7],
      'templateId': '1207161234567890123',
      'version': 0,
    });
    expect(find.text('Off'), findsOneWidget);
  });

  testWidgets('turns quiet hours off', (tester) async {
    final (h, _) = await openWith(tester, AppFeature.reminders.path);
    await tester.tap(find.text('No reminders from 9:00 PM to 9:00 AM'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Keep quiet hours'));
    await tester.pumpAndSettle();
    expect(find.text('From'), findsNothing);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final request = h.backend.lastRequest('PUT', '/v1/reminder-settings');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(requestBody(request), {'quietEnd': '09:00', 'quietStart': '09:00'});
    expect(find.text('No quiet hours: reminders can go at any time'), findsOneWidget);
  });

  testWidgets('the delivery log filters by status and shows each attempt', (tester) async {
    final (h, _) = await openWith(tester, AppFeature.reminders.path);
    await tapVisible(tester, find.text('What was sent, what is waiting and what was skipped'));
    expect(h.backend.lastRequest('GET', '/v1/notifications').queryParameters, {'channel': 'SMS', 'size': 30});
    expect(find.text('SH2612-00004 · Dec 5, 2026 · 7 days after'), findsOneWidget);
    expect(find.text('SH2612-00005 · Dec 6, 2026 · 3 days before · Waiting for quiet hours to end'), findsOneWidget);

    await tester.ensureVisible(find.widgetWithText(ChoiceChip, 'Not delivered'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(ChoiceChip, 'Not delivered'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('GET', '/v1/notifications').queryParameters['status'], 'DEAD');
    expect(find.textContaining('SH2612-00005'), findsNothing);

    await tester.tap(find.textContaining('SH2612-00004'));
    await tester.pumpAndSettle();
    expect(find.text('2 attempts'), findsOneWidget);
    expect(find.text('Failed, will try again · HTTP_503'), findsOneWidget);
    expect(find.text('Failed · HTTP_503'), findsOneWidget);
  });

  testWidgets('records that a customer agreed to SMS reminders, then said no', (tester) async {
    final (h, _) = await openWith(tester, '/f/customers');
    await openSharma(tester);
    expect(find.text('Not asked yet: no reminders are sent'), findsOneWidget);

    await tester.tap(find.text('Customer agreed'));
    await tester.pumpAndSettle();
    final save = find.widgetWithText(FilledButton, 'Save');
    expect(tester.widget<FilledButton>(save).onPressed, isNull);
    await tester.tap(find.text('Told us'));
    await tester.enterText(find.widgetWithText(TextField, 'Note (optional)'), 'agreed at the shop');
    await tester.pumpAndSettle();
    await tester.tap(save);
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('PUT', '/v1/customers/c1/sms-consent')), {
      'consent': 'OPTED_IN',
      'note': 'agreed at the shop',
      'source': 'VERBAL',
    });
    expect(find.text('Agreed to SMS reminders'), findsOneWidget);
    expect(find.text('Told us · Dec 6, 2026 · agreed at the shop'), findsOneWidget);

    await tester.tap(find.text('Stop reminders'));
    await tester.pumpAndSettle();
    expect(find.text('No more reminders will go to this customer, including ones already planned.'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Stop reminders'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('PUT', '/v1/customers/c1/sms-consent')), {
      'consent': 'OPTED_OUT',
      'note': null,
      'source': null,
    });
    expect(find.text('Said no: no reminders are sent'), findsOneWidget);
  });

  testWidgets('warns when the customer has no phone, and opens their reminder messages', (tester) async {
    final (h, data) = await openWith(tester, '/f/customers');
    data.consent['hasPhone'] = false;
    await openSharma(tester);
    expect(find.text('This customer has no phone number, so no SMS can go to them.'), findsOneWidget);
    await tapVisible(tester, find.text('Reminder messages'));
    expect(h.backend.lastRequest('GET', '/v1/notifications').queryParameters['customerId'], 'c1');
    expect(find.text('Reminder messages · Sharma Stores'), findsOneWidget);
  });

  testWidgets('members who may not send reminders see no SMS section', (tester) async {
    await openWith(tester, '/f/customers', role: 'WORKER', permissions: ['CUSTOMER_READ']);
    await tester.tap(find.text('Sharma Stores'));
    await tester.pumpAndSettle();
    expect(find.text('SMS reminders'), findsNothing);
  });
}
