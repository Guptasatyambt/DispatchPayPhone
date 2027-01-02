import 'package:dio/dio.dart';
import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/features/imports/data/import_repository.dart';
import 'package:dispatchpay/features/workers/data/permission_catalog.dart';
import 'package:dispatchpay/features/workers/presentation/invitation_share_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/misc.dart' show Override;
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';

/// The owner-only worker endpoints of one business, in memory.
class FakeWorkers {
  final workers = <String, Map<String, Object?>>{
    'w1': {
      'membershipId': 'w1',
      'email': 'ravi@example.com',
      'mobile': '+919812345678',
      'status': 'ACTIVE',
      'joinedAt': '2026-11-20T10:00:00Z',
      'permissions': ['PRODUCT_READ', 'ORDER_READ'],
      'godownScope': {
        'all': false,
        'godownIds': ['g1'],
      },
      'version': 4,
    },
  };

  final godowns = [
    {'id': 'g1', 'name': 'Main godown', 'version': 0},
    {'id': 'g2', 'name': 'Station road', 'version': 0},
  ];

  /// When set, the next access change answers 409 VERSION_CONFLICT.
  bool conflictNext = false;

  Map<String, Object?> _bump(Map<String, Object?> w) => w..['version'] = (w['version']! as int) + 1;

  Future<FakeResponse?> handle(RequestOptions o) async {
    final segments = Uri.parse(o.path).pathSegments;
    if (o.path == '/v1/godowns') {
      return FakeResponse(200, {'items': godowns, 'page': 0, 'size': 30, 'totalElements': 2, 'totalPages': 1});
    }
    if (o.method == 'POST' && o.path == '/v1/iam/invitations') {
      return FakeResponse(201, {
        'id': 'inv1',
        'businessId': 'b1',
        'businessName': 'Sharma Traders',
        'email': requestBody(o)['email'],
        'status': 'PENDING',
        'createdAt': '2026-12-06T10:00:00Z',
        'expiresAt': '2099-12-13T10:00:00Z',
        'inviteLink': 'https://dispatchpay.example/invite/tok123',
      });
    }
    if (segments.length < 3 || segments[2] != 'workers') return null;
    if (segments.length == 3) {
      return FakeResponse(200, {
        'items': [
          for (final w in workers.values)
            {
              for (final k in ['membershipId', 'email', 'mobile', 'status', 'joinedAt']) k: w[k],
            },
        ],
        'page': 0,
        'size': 30,
        'totalElements': workers.length,
        'totalPages': 1,
      });
    }
    final worker = workers[segments[3]]!;
    final action = segments.length > 4 ? segments[4] : null;
    if (o.method != 'GET' && action != 'suspend' && conflictNext) {
      conflictNext = false;
      return FakeResponse(409, problem(409, 'VERSION_CONFLICT'));
    }
    switch ((o.method, action)) {
      case ('GET', null):
        return FakeResponse(200, worker);
      case ('PUT', 'permissions'):
        worker['permissions'] = requestBody(o)['permissions'];
        return FakeResponse(200, _bump(worker));
      case ('PUT', 'godowns'):
        worker['godownScope'] = {'all': false, 'godownIds': requestBody(o)['godownIds']};
        return FakeResponse(200, _bump(worker));
      case ('POST', 'suspend'):
        worker['status'] = 'SUSPENDED';
        return FakeResponse(200, _bump(worker));
      case ('POST', 'reactivate'):
        worker
          ..['status'] = 'ACTIVE'
          ..['permissions'] = requestBody(o)['permissions'];
        return FakeResponse(200, _bump(worker));
    }
    return null;
  }
}

Future<(AppHarness, FakeWorkers)> openWorkers(WidgetTester tester, {List<Override> overrides = const []}) async {
  final data = FakeWorkers();
  final backend = FakeBackend()..onRequest = data.handle;
  final h = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend, overrides: overrides);
  h.container.read(routerProvider).go('/f/workers');
  await tester.pumpAndSettle();
  return (h, data);
}

Future<void> openRavi(WidgetTester tester) async {
  await tester.tap(find.text('ravi@example.com'));
  await tester.pumpAndSettle();
}

Future<void> reveal(WidgetTester tester, Finder finder) async {
  await tester.scrollUntilVisible(finder, 100, scrollable: find.byType(Scrollable).first);
  await tester.ensureVisible(finder);
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('lists workers with their status', (tester) async {
    await openWorkers(tester);
    expect(find.text('ravi@example.com'), findsOneWidget);
    expect(find.text('Active'), findsOneWidget);
  });

  testWidgets('invites a worker by email and shares the link', (tester) async {
    final opened = <Uri>[];
    final shared = <String>[];
    final (h, data) = await openWorkers(
      tester,
      overrides: [
        linkOpenerProvider.overrideWithValue((uri) async {
          opened.add(uri);
          return true;
        }),
        shareSheetProvider.overrideWithValue(({required text, required subject}) async => shared.add(text)),
      ],
    );
    await tester.tap(find.text('Invite worker'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'not-an-email');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(h.backend.requests.where((r) => r.path == '/v1/iam/invitations'), isEmpty);

    await tester.enterText(find.byType(TextField).last, 'meena@example.com');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final request = h.backend.lastRequest('POST', '/v1/iam/invitations');
    expect(requestBody(request), {'email': 'meena@example.com'});
    expect(request.headers['Idempotency-Key'], isNotNull);

    // The owner sees the link the backend returned and can send it themselves.
    expect(find.text('Invitation sent'), findsOneWidget);
    expect(find.text('https://dispatchpay.example/invite/tok123'), findsOneWidget);
    await tester.tap(find.text('WhatsApp'));
    await tester.pumpAndSettle();
    expect(opened.single.host, 'wa.me');
    final message = opened.single.queryParameters['text']!;
    expect(message, contains('Sharma Traders'));
    expect(message, contains('meena@example.com'));
    expect(message, contains('https://dispatchpay.example/invite/tok123'));

    await tester.tap(find.text('SMS'));
    await tester.pumpAndSettle();
    expect(opened.last.scheme, 'sms');
    await reveal(tester, find.text('Email'));
    await tester.tap(find.text('Email'));
    await tester.pumpAndSettle();
    expect(opened.last.scheme, 'mailto');
    expect(opened.last.path, 'meena@example.com');
    await reveal(tester, find.text('More apps'));
    await tester.tap(find.text('More apps'));
    await tester.pumpAndSettle();
    expect(shared.single, message);

    // After closing, the invitation waits on the workers screen to be shared again.
    await reveal(tester, find.text('Done'));
    await tester.tap(find.text('Done'));
    await tester.pumpAndSettle();
    expect(find.text('Invites waiting'), findsOneWidget);
    await tester.tap(find.text('Invites waiting'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('meena@example.com'));
    await tester.pumpAndSettle();
    expect(find.text('Share invitation'), findsOneWidget);
    expect(find.text('https://dispatchpay.example/invite/tok123'), findsOneWidget);

    // Once she has joined, the invitation is forgotten.
    data.workers['w2'] = {
      'membershipId': 'w2',
      'email': 'Meena@example.com',
      'status': 'ACTIVE',
      'joinedAt': '2026-12-07T10:00:00Z',
      'permissions': <String>[],
      'version': 0,
    };
    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.pageBack();
    await tester.pumpAndSettle();
    h.container.read(routerProvider).go('/home');
    await tester.pumpAndSettle();
    h.container.read(routerProvider).go('/f/workers');
    await tester.pumpAndSettle();
    expect(find.text('Meena@example.com'), findsOneWidget);
    expect(find.text('1 invitation waiting'), findsNothing);
  });

  testWidgets('a link the phone cannot open says so', (tester) async {
    await openWorkers(tester, overrides: [linkOpenerProvider.overrideWithValue((uri) async => false)]);
    await tester.tap(find.text('Invite worker'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField).last, 'meena@example.com');
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('WhatsApp'));
    await tester.pumpAndSettle();
    expect(find.textContaining('No app on this phone can open that'), findsOneWidget);
  });

  testWidgets('back leaves a worker first, then the screen for its tab', (tester) async {
    final (h, _) = await openWorkers(tester);
    await openRavi(tester);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(h.location, '/f/workers');
    expect(find.text('ravi@example.com'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(h.location, '/more');
  });

  testWidgets('detail shows permissions by area and godown names', (tester) async {
    await openWorkers(tester);
    await openRavi(tester);
    expect(find.text('See products'), findsOneWidget);
    expect(find.text('See orders'), findsOneWidget);
    expect(find.text('Main godown'), findsOneWidget);
  });

  testWidgets('granting a permission also grants what it needs, after a review', (tester) async {
    final (h, data) = await openWorkers(tester);
    await openRavi(tester);
    await tester.tap(find.text('Change').first);
    await tester.pumpAndSettle();

    await reveal(tester, find.text('Add and edit customers'));
    await tester.tap(find.text('Add and edit customers'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Review changes'));
    await tester.pumpAndSettle();
    expect(find.text('+  Add and edit customers'), findsOneWidget);
    expect(find.text('+  See customers'), findsOneWidget);

    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    final request = h.backend.lastRequest('PUT', '/v1/iam/workers/w1/permissions');
    expect(requestBody(request), {
      'permissions': ['PRODUCT_READ', 'CUSTOMER_READ', 'CUSTOMER_MANAGE', 'ORDER_READ'],
      'version': 4,
    });
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(data.workers['w1']!['version'], 5);
    expect(find.textContaining('Add and edit customers'), findsOneWidget);
  });

  testWidgets('unticking a read permission takes away what depends on it', (tester) async {
    final (h, data) = await openWorkers(tester);
    data.workers['w1']!['permissions'] = ['ORDER_READ', 'ORDER_CREATE'];
    await openRavi(tester);
    await tester.tap(find.text('Change').first);
    await tester.pumpAndSettle();
    await reveal(tester, find.text('See orders'));
    await tester.tap(find.text('See orders'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Review changes'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('PUT', '/v1/iam/workers/w1/permissions'))['permissions'], isEmpty);
  });

  testWidgets('seeing buying prices is granted with seeing products', (tester) async {
    final (h, data) = await openWorkers(tester);
    data.workers['w1']!['permissions'] = <String>[];
    await openRavi(tester);
    await tester.tap(find.text('Change').first);
    await tester.pumpAndSettle();
    await reveal(tester, find.text('See and set buying prices'));
    await tester.tap(find.text('See and set buying prices'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Review changes'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('PUT', '/v1/iam/workers/w1/permissions'))['permissions'], [
      'PRODUCT_READ',
      'PRODUCT_COST_READ',
    ]);
  });

  testWidgets('the reports and reminders permissions can be granted', (tester) async {
    await openWorkers(tester);
    await openRavi(tester);
    await tester.tap(find.text('Change').first);
    await tester.pumpAndSettle();
    await reveal(tester, find.text('Send reminders'));
    for (final label in ['See reports', 'Send reminders']) {
      final tile = tester.widget<CheckboxListTile>(find.widgetWithText(CheckboxListTile, label));
      expect(tile.onChanged, isNotNull, reason: label);
    }
    expect(find.text('Future update'), findsNothing);
  });

  testWidgets('selects and clears a whole section, or everything', (tester) async {
    final (h, data) = await openWorkers(tester);
    data.workers['w1']!['permissions'] = ['CUSTOMER_READ'];
    await openRavi(tester);
    await tester.tap(find.text('Change').first);
    await tester.pumpAndSettle();
    final everything = [for (final group in permissionCatalog.values) ...group.where((p) => !isFuturePermission(p))];
    final all = find.widgetWithText(CheckboxListTile, 'Select all permissions');
    final stock = find.widgetWithText(CheckboxListTile, 'Select all: Stock');
    bool? value(Finder tile) => tester.widget<CheckboxListTile>(tile).value;
    expect(value(all), isNull); // some, not all
    expect(find.text('1 of ${everything.length} chosen'), findsOneWidget);

    // A section brings what it needs from others, and leaves the rest alone.
    await reveal(tester, stock);
    expect(value(stock), isFalse);
    await tester.tap(stock);
    await tester.pumpAndSettle();
    expect(value(stock), isTrue);
    await tester.tap(find.text('Review changes'));
    await tester.pumpAndSettle();
    expect(find.text('+  See products'), findsOneWidget);
    expect(find.textContaining('+  '), findsNWidgets(4));
    await tester.tap(find.text('Back'));
    await tester.pumpAndSettle();
    await tester.tap(stock);
    await tester.pumpAndSettle();
    expect(value(stock), isFalse);

    await tester.drag(find.byType(Scrollable).first, const Offset(0, 3000));
    await tester.pumpAndSettle();
    await tester.tap(all);
    await tester.pumpAndSettle();
    expect(value(all), isTrue);
    await tester.tap(find.text('Review changes'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    final sent = h.backend.requests.lastWhere((r) => r.method == 'PUT' && r.path.endsWith('/permissions'));
    expect((requestBody(sent)['permissions']! as List).toSet(), everything.toSet());
  });

  test('clearing a section also clears what depends on it elsewhere', () {
    final products = permissionCatalog[PermissionGroup.masterData]!;
    expect(toggleGrants({'STOCK_READ', 'STOCK_INWARD', 'PRODUCT_READ'}, products, granted: false), {'STOCK_READ'});
  });

  testWidgets('a version conflict explains and reloads the worker', (tester) async {
    final (h, data) = await openWorkers(tester);
    await openRavi(tester);
    await tester.tap(find.text('Change').first);
    await tester.pumpAndSettle();
    data.conflictNext = true;
    await tester.tap(find.text('See products'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Review changes'));
    await tester.pumpAndSettle();
    await tester.tap(find.widgetWithText(FilledButton, 'Save'));
    await tester.pumpAndSettle();
    expect(find.textContaining('Someone else changed this record'), findsOneWidget);
    await tester.tap(find.text('OK'));
    await tester.pumpAndSettle();
    expect(find.text('Permissions'), findsOneWidget); // back on the detail
    expect(h.backend.requests.where((r) => r.method == 'GET' && r.path == '/v1/iam/workers/w1'), hasLength(2));
  });

  testWidgets('chooses the godowns a worker works in', (tester) async {
    final (h, _) = await openWorkers(tester);
    await openRavi(tester);
    await tester.tap(find.text('Change').last);
    await tester.pumpAndSettle();
    await tester.tap(find.text('Station road'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Save'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('PUT', '/v1/iam/workers/w1/godowns')), {
      'godownIds': ['g1', 'g2'],
      'version': 4,
    });
    expect(find.text('Main godown, Station road'), findsOneWidget);
  });

  testWidgets('suspends, then reactivates with reviewed permissions', (tester) async {
    final (h, _) = await openWorkers(tester);
    await openRavi(tester);
    await reveal(tester, find.widgetWithText(OutlinedButton, 'Suspend'));
    await tester.tap(find.widgetWithText(OutlinedButton, 'Suspend'));
    await tester.pumpAndSettle();
    expect(find.textContaining('loses access to this business right away'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Suspend'));
    await tester.pumpAndSettle();
    final suspend = h.backend.lastRequest('POST', '/v1/iam/workers/w1/suspend');
    expect(suspend.headers.containsKey('Idempotency-Key'), isFalse);
    // Back to the top of the page, where the status is.
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await tester.pumpAndSettle();
    expect(find.text('Suspended'), findsOneWidget);
    expect(find.text('Change'), findsNothing);

    await reveal(tester, find.text('Reactivate'));
    await tester.tap(find.text('Reactivate'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('See products')); // not given back
    await tester.pumpAndSettle();
    await tester.tap(find.text('Review changes'));
    await tester.pumpAndSettle();
    expect(find.textContaining('comes back with 1 permission'), findsOneWidget);
    await tester.tap(find.widgetWithText(FilledButton, 'Reactivate'));
    await tester.pumpAndSettle();
    expect(requestBody(h.backend.lastRequest('POST', '/v1/iam/workers/w1/reactivate')), {
      'permissions': ['ORDER_READ'],
      'version': 5,
    });
    await tester.drag(find.byType(Scrollable).first, const Offset(0, 2000));
    await tester.pumpAndSettle();
    expect(find.text('Active'), findsOneWidget);
  });
}
