import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';
import '../payments/payments_test.dart' show reveal;

/// The voice backend for one command: it is read after [readsUntilProposal]
/// checks, asks which customer was meant, then waits for confirmation.
class FakeVoice {
  FakeVoice({this.readsUntilProposal = 1, this.finalStatus, this.intent, this.answer});

  final int readsUntilProposal;

  /// When set, reading ends in this status instead of a proposal.
  final String? finalStatus;

  /// With [finalStatus] ANSWERED: the query and its answer.
  final String? intent;
  final Object? answer;

  final commands = <String, Map<String, Object?>>{};
  final operations = <String, String>{};
  final confirmKeys = <String>{};
  int drafts = 0;
  int reads = 0;

  /// When set, the next confirm runs but its answer is lost on the way back.
  bool loseNextConfirm = false;

  Map<String, Object?> get _command => commands['v1']!;

  Map<String, Object?> _proposal({required int revision, required bool ready}) => {
    'revision': revision,
    'hash': 'h$revision',
    'intent': 'CREATE_ORDER',
    'readyToConfirm': ready,
    'slots': {
      'customer': {'label': ready ? 'Sharma Stores' : 'Sharma?', 'value': ready ? 'c1' : null},
      'product': {'label': 'Lux Soap 100 g', 'value': 'p9'},
      'quantity': {'label': '10 CARTON', 'value': '10'},
      'deliveryDate': {'label': 'kal → 2026-12-15', 'value': '2026-12-15'},
    },
    'openItems': ready
        ? <Object>[]
        : [
            {
              'field': 'customer',
              'kind': 'PICK',
              'mention': 'Sharma ji',
              'reason': 'MULTIPLE_MATCHES',
              'candidates': [
                {'id': 'c1', 'label': 'Sharma Stores'},
                {'id': 'c2', 'label': 'Sharma Traders'},
              ],
            },
          ],
  };

  Future<FakeResponse?> handle(RequestOptions o) async {
    switch ((o.method, o.path)) {
      case ('POST', '/v1/voice-commands'):
        final body = requestBody(o);
        final op = body['clientOperationId']! as String;
        if (operations[op] case final id?) return FakeResponse(202, commands[id]);
        final id = 'v${commands.length + 1}';
        operations[op] = id;
        commands[id] = {
          'id': id,
          'clientOperationId': op,
          'transcript': body['transcript'],
          'locale': body['locale'],
          'status': 'RECEIVED',
          'createdAt': '2026-12-14T09:00:00Z',
          'expiresAt': '2026-12-14T10:00:00Z',
        };
        return FakeResponse(202, commands[id]);
      case ('GET', '/v1/voice-commands/v1'):
        if (_command['status'] == 'RECEIVED' && ++reads >= readsUntilProposal) {
          if (finalStatus != null) {
            _command
              ..['status'] = finalStatus
              ..['intent'] = intent
              ..['answer'] = answer;
          } else {
            _command
              ..['status'] = 'NEEDS_CLARIFICATION'
              ..['intent'] = 'CREATE_ORDER'
              ..['proposal'] = _proposal(revision: 1, ready: false);
          }
        }
        return FakeResponse(200, _command);
      case ('POST', '/v1/voice-commands/v1/clarifications'):
        final body = requestBody(o);
        final revision = (_command['proposal']! as Map<String, Object?>)['revision'];
        if (body['revision'] != revision) return FakeResponse(409, problem(409, 'VERSION_CONFLICT'));
        _command
          ..['status'] = 'READY_TO_CONFIRM'
          ..['proposal'] = _proposal(revision: 2, ready: true);
        return FakeResponse(200, _command);
      case ('POST', '/v1/voice-commands/v1/confirm'):
        final key = o.headers['Idempotency-Key']! as String;
        if (confirmKeys.add(key)) {
          drafts++;
          _command
            ..['status'] = 'EXECUTED'
            ..['result'] = {'id': 'o77', 'type': 'sales_order'};
        }
        if (loseNextConfirm) {
          loseNextConfirm = false;
          throw DioException.connectionError(requestOptions: o, reason: 'lost');
        }
        return FakeResponse(200, _command);
      case ('POST', '/v1/voice-commands/v1/cancel'):
        _command['status'] = 'CANCELLED';
        return FakeResponse(200, _command);
    }
    return null;
  }
}

Future<(AppHarness, FakeVoice)> openVoice(
  WidgetTester tester, {
  FakeVoice? voice,
  String role = 'OWNER',
  List<String> permissions = const [],
}) async {
  voice ??= FakeVoice();
  final backend = FakeBackend(
    memberships: [membership('b1', 'Sharma Traders', role: role)],
    workerPermissions: {'b1': permissions},
  )..onRequest = voice.handle;
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
  h.container.read(routerProvider).go(AppFeature.voiceCommands.path);
  await tester.pumpAndSettle();
  return (h, voice);
}

/// Types and sends a command, then lets the first check answer.
Future<void> send(WidgetTester tester, String text) async {
  await tester.enterText(find.byType(TextField), text);
  await _tapSend(tester);
  await tester.pumpAndSettle();
  await tester.pump(const Duration(seconds: 1));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('a typed command becomes a proposal, is clarified, and confirmed once', (tester) async {
    final (h, voice) = await openVoice(tester);
    await _tapSend(tester);
    await tester.pumpAndSettle();
    expect(find.text('Type what to do first.'), findsOneWidget);

    await send(tester, 'Sharma ji ko 10 carton Lux kal bhejna');
    final submit = requestBody(h.backend.lastRequest('POST', '/v1/voice-commands'));
    expect(submit['transcript'], 'Sharma ji ko 10 carton Lux kal bhejna');
    expect(submit['locale'], 'en-IN');
    expect(submit['asrVersion'], 'keyboard');
    expect(submit['capturedAt'], endsWith('Z'));
    expect(submit['clientOperationId'], isNotNull);

    // The proposal in plain words, what will happen, and the open question.
    expect(find.text('New order'), findsOneWidget);
    expect(find.text('Lux Soap 100 g'), findsOneWidget);
    expect(find.text('kal → 2026-12-15'), findsOneWidget);
    expect(find.textContaining('creates a draft order'), findsOneWidget);
    expect(find.text('Confirm'), findsNothing);
    await reveal(tester, find.text('Sharma Traders'));
    expect(find.textContaining('Heard “Sharma ji”'), findsOneWidget);
    expect(find.textContaining('More than one match'), findsOneWidget);

    await tester.tap(find.widgetWithText(ChoiceChip, 'Sharma Stores'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save answers'));
    await tester.pumpAndSettle();
    final clarify = requestBody(h.backend.lastRequest('POST', '/v1/voice-commands/v1/clarifications'));
    expect(clarify['revision'], 1);
    expect(clarify['answers'], [
      {'field': 'customer', 'candidateId': 'c1', 'value': null},
    ]);

    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    final confirm = h.backend.lastRequest('POST', '/v1/voice-commands/v1/confirm');
    expect(requestBody(confirm), {'revision': 2, 'hash': 'h2'});
    expect(voice.drafts, 1);
    expect(find.text('Done. Here is what was created.'), findsOneWidget);
    expect(find.text('Order'), findsOneWidget);
  });

  testWidgets('a lost answer after confirming, then a retry, creates exactly one draft', (tester) async {
    final (h, voice) = await openVoice(tester);
    await send(tester, 'Sharma ji ko 10 carton Lux kal bhejna');
    await reveal(tester, find.widgetWithText(ChoiceChip, 'Sharma Stores'));
    await tester.tap(find.widgetWithText(ChoiceChip, 'Sharma Stores'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save answers'));
    await tester.pumpAndSettle();

    voice.loseNextConfirm = true;
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();
    expect(find.byType(AlertDialog), findsOneWidget); // can't tell whether it ran
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Confirm'));
    await tester.pumpAndSettle();

    final confirms = h.backend.requests.where((r) => r.path == '/v1/voice-commands/v1/confirm').toList();
    expect(confirms, hasLength(2));
    expect(confirms[0].headers['Idempotency-Key'], confirms[1].headers['Idempotency-Key']);
    expect(voice.drafts, 1);
    expect(find.text('Done. Here is what was created.'), findsOneWidget);
  });

  testWidgets('a lost answer after sending, then sending again, makes one command', (tester) async {
    final voice = FakeVoice();
    var lost = false;
    final backend = FakeBackend(memberships: [membership('b1', 'Sharma Traders')])
      ..onRequest = (o) async {
        if (o.path == '/v1/voice-commands' && !lost) {
          lost = true;
          await voice.handle(o); // the command is made, but the answer never arrives
          throw DioException.connectionError(requestOptions: o, reason: 'lost');
        }
        return voice.handle(o);
      };
    final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
    h.container.read(routerProvider).go(AppFeature.voiceCommands.path);
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), 'Ramesh se paanch hazaar cash mile');
    await _tapSend(tester);
    await tester.pumpAndSettle();
    await _tapSend(tester);
    await tester.pumpAndSettle();
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();

    final sent = h.backend.requests.where((r) => r.path == '/v1/voice-commands').toList();
    expect(sent, hasLength(2));
    expect(requestBody(sent[0])['clientOperationId'], requestBody(sent[1])['clientOperationId']);
    expect(voice.commands, hasLength(1));
  });

  testWidgets('a stale answer reloads the latest proposal', (tester) async {
    final (h, voice) = await openVoice(tester);
    await send(tester, 'Sharma ji ko 10 carton Lux kal bhejna');
    // Meanwhile the proposal moved on to a new revision.
    (voice.commands['v1']!['proposal']! as Map<String, Object?>)['revision'] = 5;
    await reveal(tester, find.widgetWithText(ChoiceChip, 'Sharma Stores'));
    await tester.tap(find.widgetWithText(ChoiceChip, 'Sharma Stores'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save answers'));
    await tester.pumpAndSettle();
    expect(find.text('The proposal changed. Here is the latest one.'), findsOneWidget);
    expect(h.backend.requests.where((r) => r.method == 'GET' && r.path == '/v1/voice-commands/v1'), hasLength(2));
  });

  testWidgets('keeps checking with growing waits while the backend reads', (tester) async {
    final (h, _) = await openVoice(tester, voice: FakeVoice(readsUntilProposal: 3));
    await tester.enterText(find.byType(TextField), 'Sharma ji ko 10 carton');
    await _tapSend(tester);
    // Not pumpAndSettle: that would run the clock past every check.
    final reading = find.text('Understanding what you said…');
    for (var i = 0; i < 20 && reading.evaluate().isEmpty; i++) {
      await tester.pump(const Duration(milliseconds: 50)); // the answer arrives and the page opens
    }
    expect(reading, findsOneWidget);
    int reads() => h.backend.requests.where((r) => r.path == '/v1/voice-commands/v1').length;
    expect(reads(), 0);
    await tester.pump(const Duration(milliseconds: 1100)); // the first check, after 1 s
    expect(reads(), 1);
    await tester.pump(const Duration(milliseconds: 1500)); // ~2.6 s: the next wait is 2 s
    expect(reads(), 1);
    await tester.pump(const Duration(seconds: 1)); // ~3.6 s
    expect(reads(), 2);
    await tester.pump(const Duration(seconds: 4)); // ~7.6 s: then 4 s
    await tester.pumpAndSettle();
    expect(reads(), 3);
    expect(find.text('New order'), findsOneWidget);
  });

  testWidgets('too many things at once asks to say one at a time, and can be edited and resent', (tester) async {
    await openVoice(tester, voice: FakeVoice(finalStatus: 'NEEDS_SPLIT'));
    await send(tester, 'Sharma ko 10 carton bhejo aur Ramesh se 5000 cash mile');
    expect(find.text('That was more than one thing. Say one thing at a time.'), findsOneWidget);
    await tester.tap(find.text('Edit and send again'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Sharma ko 10 carton bhejo aur Ramesh se 5000 cash mile'), findsOneWidget);
  });

  testWidgets('a query answer shows its figures as cards, its facts in a panel and its lists as rows', (tester) async {
    await openVoice(
      tester,
      voice: FakeVoice(
        finalStatus: 'ANSWERED',
        intent: 'QUERY_OUTSTANDING',
        answer: {
          'customerName': 'Sharma Stores',
          'outstanding': 845000,
          'openInvoices': 3,
          'oldestDueDate': '2026-11-20',
          'invoices': [
            {'number': 'SH2612-00003', 'dueDate': '2026-12-01', 'outstanding': 300000, 'status': 'OVERDUE'},
          ],
        },
      ),
    );
    await send(tester, 'Sharma ka kitna baaki hai');
    expect(find.text('Amount owed'), findsOneWidget);
    expect(find.text('Answered'), findsOneWidget);
    expect(find.text('₹8,450.00'), findsOneWidget);
    expect(find.text('Open invoices'), findsOneWidget);
    await reveal(tester, find.text('Sharma Stores'));
    expect(find.text('Nov 20, 2026'), findsOneWidget);
    await reveal(tester, find.text('SH2612-00003'));
    expect(find.text('₹3,000.00'), findsOneWidget);
    expect(find.text('Due date: Dec 1, 2026'), findsOneWidget);
    expect(find.text('Status: Overdue'), findsOneWidget);
  });

  testWidgets('a command that has not run can be cancelled', (tester) async {
    final (h, voice) = await openVoice(tester);
    await send(tester, 'Sharma ji ko 10 carton Lux kal bhejna');
    await tester.tap(find.text('Cancel command'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Cancel command'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('POST', '/v1/voice-commands/v1/cancel').headers['Idempotency-Key'], isNotNull);
    expect(find.textContaining('Nothing was created.'), findsOneWidget);
    expect(voice.drafts, 0);
  });

  testWidgets('recent commands are listed and reopen', (tester) async {
    await openVoice(tester);
    await send(tester, 'Sharma ji ko 12 carton Lux bhejna');
    await tester.pageBack();
    await tester.pumpAndSettle();
    await reveal(tester, find.text('Recent'));
    expect(find.text('Recent'), findsOneWidget);
    await reveal(tester, find.text('Sharma ji ko 12 carton Lux bhejna'));
    await tester.tap(find.text('Sharma ji ko 12 carton Lux bhejna'));
    await tester.pumpAndSettle();
    expect(find.text('New order'), findsOneWidget);
  });

  testWidgets('a customer not found can be added, then the command is read again', (tester) async {
    final voice = FakeVoice();
    final backend = FakeBackend(memberships: [membership('b1', 'Sharma Traders')])
      ..onRequest = (o) async {
        switch ((o.method, o.path)) {
          case ('GET', '/v1/voice-commands/v1'):
            final answer = await voice.handle(o);
            // The backend knows no one called Upendra.
            final proposal = voice.commands['v1']!['proposal'] as Map<String, Object?>?;
            proposal?['openItems'] = [
              {
                'field': 'customer',
                'kind': 'PICK',
                'mention': 'Upendra',
                'reason': 'NOT_FOUND',
                'candidates': <Object>[],
              },
            ];
            return answer;
          case ('POST', '/v1/customers'):
            final body = requestBody(o);
            return FakeResponse(201, {'id': 'c9', 'username': body['username'], 'name': body['name'], 'version': 0});
          case ('GET', '/v1/voice-commands/v2'):
            // Read again, the new customer is found.
            return FakeResponse(200, {
              ...voice.commands['v2']!,
              'status': 'READY_TO_CONFIRM',
              'intent': 'CREATE_ORDER',
              'proposal': {
                'revision': 1,
                'hash': 'h1',
                'intent': 'CREATE_ORDER',
                'readyToConfirm': true,
                'slots': {
                  'customer': {'label': 'Upendra Kumar', 'value': 'c9'},
                },
                'openItems': <Object>[],
              },
            });
        }
        return voice.handle(o);
      };
    final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
    h.container.read(routerProvider).go(AppFeature.voiceCommands.path);
    await tester.pumpAndSettle();
    await send(tester, 'Upendra ko 10 bag DAP bhejna');

    // Nothing to pick, so no Answer button: the way forward is adding the customer.
    expect(find.text('Save answers'), findsNothing);
    await reveal(tester, find.text('Add this customer'));
    expect(find.text('No match found in your records.'), findsOneWidget);
    await tester.tap(find.text('Add this customer'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Upendra'), findsOneWidget, reason: 'the heard name is filled in');
    await tester.enterText(find.widgetWithText(TextField, 'Upendra'), 'Upendra Kumar');
    await tester.enterText(find.widgetWithText(TextFormField, 'Username'), 'upendra');
    await tester.scrollUntilVisible(find.text('Save'), 100, scrollable: find.byType(Scrollable).first);
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/customers'))['name'], 'Upendra Kumar');

    await reveal(tester, find.text('Added Upendra Kumar. Read the command again so it uses it.'));
    await tester.tap(find.text('Read again'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('POST', '/v1/voice-commands/v1/cancel'), isNotNull);
    final sent = h.backend.requests.where((r) => r.path == '/v1/voice-commands').toList();
    expect(sent, hasLength(2));
    expect(requestBody(sent[1])['transcript'], 'Upendra ko 10 bag DAP bhejna');
    expect(requestBody(sent[1])['clientOperationId'], isNot(requestBody(sent[0])['clientOperationId']));
    await tester.pump(const Duration(seconds: 1));
    await tester.pumpAndSettle();
    expect(find.text('Upendra Kumar'), findsOneWidget);
    expect(find.text('Confirm'), findsOneWidget);
  });

  testWidgets('a member who cannot add customers is told to ask the owner', (tester) async {
    final voice = FakeVoice();
    final backend =
        FakeBackend(
            memberships: [membership('b1', 'Sharma Traders', role: 'WORKER')],
            workerPermissions: {
              'b1': ['VOICE_COMMAND_USE'],
            },
          )
          ..onRequest = (o) async {
            final answer = await voice.handle(o);
            if (o.method == 'GET') {
              (voice.commands['v1']!['proposal'] as Map<String, Object?>?)?['openItems'] = [
                {'field': 'items[0].product', 'kind': 'RESTATE', 'mention': 'sobori', 'reason': 'NOT_FOUND'},
              ];
            }
            return answer;
          };
    final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
    h.container.read(routerProvider).go(AppFeature.voiceCommands.path);
    await tester.pumpAndSettle();
    await send(tester, 'Upendra ko sobori bhejna');
    await reveal(tester, find.text('Ask the owner to add it, then send the command again.'));
    expect(find.text('Add this product'), findsNothing);
  });

  /// Opens the voice screen with the backend's open items replaced by [items].
  Future<(AppHarness, FakeVoice)> openWithItems(WidgetTester tester, List<Map<String, Object?>> items) async {
    final voice = FakeVoice();
    final backend = FakeBackend(memberships: [membership('b1', 'Sharma Traders', role: 'OWNER')])
      ..onRequest = (o) async {
        final answer = await voice.handle(o);
        final proposal = voice.commands['v1']?['proposal'] as Map<String, Object?>?;
        if (o.method == 'GET' && proposal?['revision'] == 1) proposal!['openItems'] = items;
        return answer;
      };
    final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
    h.container.read(routerProvider).go(AppFeature.voiceCommands.path);
    await tester.pumpAndSettle();
    return (h, voice);
  }

  testWidgets('a missing date is picked on a calendar and sent as yyyy-MM-dd', (tester) async {
    final (h, _) = await openWithItems(tester, [
      {'field': 'requestedDate', 'kind': 'VALUE', 'reason': 'MISSING'},
    ]);
    await send(tester, 'Sharma ji ko 10 carton Lux bhejna');
    await reveal(tester, find.byIcon(Icons.calendar_today_outlined));
    await tester.tap(find.byIcon(Icons.calendar_today_outlined));
    await tester.pumpAndSettle();
    await tester.tap(find.text('20'));
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save answers'));
    await tester.pumpAndSettle();
    final clarify = requestBody(h.backend.lastRequest('POST', '/v1/voice-commands/v1/clarifications'));
    final answer = (clarify['answers']! as List).single as Map<String, Object?>;
    expect(answer['field'], 'requestedDate');
    expect(answer['value'], matches(RegExp(r'^\d{4}-\d{2}-20$')));
  });

  testWidgets('no items heard offers to edit the words and send again', (tester) async {
    final (h, _) = await openWithItems(tester, [
      {'field': 'items', 'kind': 'RESTATE', 'reason': 'MISSING'},
    ]);
    await send(tester, 'Sharma ji ko kal bhejna');
    await reveal(tester, find.textContaining('No items were heard.'));
    await tester.tap(find.widgetWithText(OutlinedButton, 'Edit and send again'));
    await tester.pumpAndSettle();
    expect(h.backend.lastRequest('POST', '/v1/voice-commands/v1/cancel'), isNotNull);
    expect(find.widgetWithText(TextField, 'Sharma ji ko kal bhejna'), findsOneWidget);
  });

  testWidgets('several matches also offer to add the one that is missing', (tester) async {
    await openVoice(tester);
    await send(tester, 'Sharma ji ko 10 carton Lux kal bhejna');
    await reveal(tester, find.text('Not in the list? Add the customer'));
    await tester.tap(find.text('Not in the list? Add the customer'));
    await tester.pumpAndSettle();
    expect(find.widgetWithText(TextField, 'Sharma ji'), findsOneWidget);
  });
}

/// Taps Send, scrolling it into view first.
Future<void> _tapSend(WidgetTester tester) async {
  await tester.ensureVisible(find.text('Send'));
  await tester.pumpAndSettle();
  await tester.tap(find.text('Send'));
}
