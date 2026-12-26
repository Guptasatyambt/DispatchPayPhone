import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/auth/session_controller.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/core/l10n/l10n.dart';
import 'package:dispatchpay/core/tenancy/business_access.dart';
import 'package:dispatchpay/core/tenancy/selected_business.dart';
import 'package:dispatchpay/features/business/data/invite_links.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/fake_adapter.dart';

void main() {
  group('isInviteLink', () {
    test('recognises invitation links only', () {
      expect(isInviteLink(Uri.parse('dispatchpay://invite?token=abc')), isTrue);
      expect(isInviteLink(Uri.parse('https://dispatchpay.example/invite?token=abc')), isTrue);
      expect(isInviteLink(Uri.parse('https://dispatchpay.example/invite/abc')), isTrue);
      expect(isInviteLink(Uri.parse('dispatchpay://orders/1')), isFalse);
      expect(isInviteLink(Uri.parse('http://dispatchpay.example/invite?token=abc')), isFalse);
      expect(isInviteLink(Uri.parse('https://dispatchpay.example/orders')), isFalse);
    });
  });

  group('BusinessAccess.canSee', () {
    BusinessAccess worker(Set<String> permissions) => BusinessAccess(
      businessId: 'b1',
      businessName: 'B',
      isOwner: false,
      permissions: permissions,
      allGodowns: false,
      godownIds: const {},
    );

    test('workers see what their grants cover; owner-only stays hidden', () {
      final access = worker({'STOCK_INWARD'});
      expect(access.canSee(AppFeature.stock), isTrue);
      expect(access.canSee(AppFeature.godowns), isTrue, reason: 'every member sees their godowns');
      expect(access.canSee(AppFeature.home), isTrue);
      expect(access.canSee(AppFeature.products), isFalse);
      expect(access.canSee(AppFeature.workers), isFalse);
      expect(access.canSee(AppFeature.ownershipTransfer), isFalse);
      expect(access.awaitingAccess, isFalse);
      expect(worker({}).awaitingAccess, isTrue);
    });
  });

  testWidgets('signed in without a business: pick one from the list; suspended ones cannot be opened', (tester) async {
    final backend = FakeBackend(
      memberships: [
        membership('b1', 'Sharma Traders'),
        membership('b2', 'Verma Stores', role: 'WORKER', status: 'SUSPENDED'),
      ],
    );
    final app = await pumpApp(tester, session: harnessSession(), backend: backend);
    expect(app.location, '/businesses');
    expect(find.text('Your businesses'), findsOneWidget);
    expect(find.text('Suspended. Ask the owner to give you access again.'), findsOneWidget);

    await tester.tap(find.text('Verma Stores'));
    await tester.pumpAndSettle();
    expect(app.location, '/businesses', reason: 'suspended membership is disabled');

    await tester.tap(find.text('Sharma Traders'));
    await tester.pumpAndSettle();
    expect(app.location, '/home');
    expect(
      app.container.read(sharedPreferencesProvider).getString(SelectedBusinessController.prefKey('u1')),
      'b1',
      reason: 'remembered for the next visit',
    );
  });

  testWidgets('no business yet: create one and land in it as the owner', (tester) async {
    final backend = FakeBackend(memberships: []);
    final app = await pumpApp(tester, session: harnessSession(), backend: backend);
    expect(find.textContaining("You're not part of any business yet"), findsOneWidget);

    await tester.tap(find.text('Create a business'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();
    expect(find.text('Enter the business name.'), findsOneWidget);
    expect(backend.requests.where((r) => r.path == '/v1/businesses'), isEmpty);

    await tester.enterText(find.byType(TextField), '  Gupta Kirana  ');
    await tester.tap(find.text('Create'));
    await tester.pumpAndSettle();

    final request = backend.lastRequest('POST', '/v1/businesses');
    expect(requestBody(request)['name'], 'Gupta Kirana');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(request.headers.containsKey('X-Business-Id'), isFalse);
    expect(app.location, '/home');
    expect(app.container.read(selectedBusinessProvider), 'b-new');
    expect(find.text('Gupta Kirana'), findsOneWidget);
  });

  testWidgets('join by pasting a code: the worker lands in the business, waiting for access', (tester) async {
    final app = await pumpApp(tester, session: harnessSession());
    await tester.tap(find.text('Join with an invite'));
    await tester.pumpAndSettle();
    expect(find.text('Paste the invite link or code the business owner sent you.'), findsOneWidget);

    await tester.enterText(find.byType(TextField), ' tok-123 ');
    await tester.tap(find.text('Join'));
    await tester.pumpAndSettle();

    final request = app.backend.lastRequest('POST', '/v1/iam/invitations/accept');
    expect(requestBody(request)['token'], 'tok-123');
    expect(request.headers['Idempotency-Key'], isNotNull);
    expect(app.location, '/home');
    expect(find.text('You joined Gupta Wholesale.'), findsOneWidget);
    expect(find.textContaining("The owner hasn't given you access to anything yet"), findsOneWidget);
  });

  testWidgets('join refusals are explained', (tester) async {
    final backend = FakeBackend()..onAccept = (_) async => FakeResponse(404, problem(404, 'NOT_FOUND'));
    final app = await pumpApp(tester, session: harnessSession(), backend: backend);
    app.container.read(routerProvider).go('/join');
    await tester.pumpAndSettle();

    await tester.enterText(find.byType(TextField), 'tok-123');
    await tester.tap(find.text('Join'));
    await tester.pumpAndSettle();
    expect(find.textContaining("This invite wasn't found, or it was sent to a different email"), findsOneWidget);

    backend.onAccept = (_) async => FakeResponse(410, problem(410, 'INVITATION_EXPIRED'));
    await tester.tap(find.text('Join'));
    await tester.pumpAndSettle();
    final en = await AppLocalizations.delegate.load(const Locale('en'));
    expect(find.text(en.errorInvitationExpired), findsOneWidget);
    expect(app.location, '/join');
  });

  testWidgets('an invite link opened while signed in goes to the join screen with the link filled in', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    const link = 'dispatchpay://invite?token=tok-xyz';
    app.links.add(Uri.parse(link));
    await tester.pumpAndSettle();

    expect(app.location, '/join');
    expect(find.text('You opened an invite link. Join this business?'), findsOneWidget);
    expect(find.text(link), findsOneWidget);

    await tester.tap(find.text('Join'));
    await tester.pumpAndSettle();
    expect(
      requestBody(app.backend.lastRequest('POST', '/v1/iam/invitations/accept'))['token'],
      link,
      reason: 'the backend accepts the whole link',
    );
    expect(app.location, '/home');
    expect(app.container.read(selectedBusinessProvider), 'b-joined');
    expect(app.container.read(pendingInviteProvider), isNull);
  });

  testWidgets('an invite link waits through sign-in', (tester) async {
    final app = await pumpApp(tester);
    app.links.add(Uri.parse('dispatchpay://invite?token=tok-xyz'));
    await tester.pumpAndSettle();
    expect(app.location, '/sign-in');

    await app.container.read(sessionControllerProvider.notifier).signIn(harnessSession());
    await tester.pumpAndSettle();
    expect(app.location, '/join');
    expect(find.text('dispatchpay://invite?token=tok-xyz'), findsOneWidget);
  });

  testWidgets('dismissing an invite link returns to where the user can go', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    app.links.add(Uri.parse('dispatchpay://invite?token=tok-xyz'));
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Cancel'));
    await tester.pumpAndSettle();
    expect(app.container.read(pendingInviteProvider), isNull);
    expect(app.location, '/businesses');
  });

  testWidgets('a worker sees only what they were granted', (tester) async {
    tester.view.physicalSize = const Size(1080, 8000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final backend = FakeBackend(
      memberships: [membership('b1', 'Sharma Traders', role: 'WORKER')],
      workerPermissions: {
        'b1': ['PRODUCT_READ'],
      },
    );
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    final drawer = find.byType(Drawer);
    expect(find.descendant(of: drawer, matching: find.textContaining('Worker')), findsOneWidget);
    expect(find.descendant(of: drawer, matching: find.text('Godowns')), findsOneWidget);
    expect(find.descendant(of: drawer, matching: find.text('Customers')), findsNothing);
    Navigator.of(tester.element(drawer)).pop();
    await tester.pumpAndSettle();

    // The More tab lists only what this worker may open.
    await tester.tap(find.text('More'));
    await tester.pumpAndSettle();
    expect(find.text('Products'), findsOneWidget);
    expect(find.text('Godowns'), findsOneWidget);
    expect(find.text('Customers'), findsNothing);
    expect(find.text('Workers'), findsNothing);
    expect(find.text('Cash receipts'), findsNothing);

    // A link or stale menu can still point at a feature without access.
    await tester.tapAt(const Offset(1000, 400));
    app.container.read(routerProvider).go(AppFeature.customers.path);
    await tester.pumpAndSettle();
    expect(find.text("You don't have permission to do this. Ask the business owner for access."), findsOneWidget);
  });

  testWidgets('a suspended membership sends the user back to the list', (tester) async {
    final backend = FakeBackend(
      memberships: [membership('b1', 'Sharma Traders', role: 'WORKER', status: 'SUSPENDED')],
    );
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
    expect(app.location, '/businesses');
    expect(find.text('You no longer have access to that business.'), findsOneWidget);
    expect(app.container.read(sharedPreferencesProvider).getString(SelectedBusinessController.prefKey('u1')), isNull);
  });

  testWidgets('switch business from the menu', (tester) async {
    final backend = FakeBackend(
      memberships: [
        membership('b1', 'Sharma Traders'),
        membership('b2', 'Verma Stores', role: 'WORKER'),
      ],
    );
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1', backend: backend);
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    await tester.tap(find.descendant(of: find.byType(Drawer), matching: find.byTooltip('Switch business')));
    await tester.pumpAndSettle();
    expect(app.location, '/businesses');

    await tester.tap(find.text('Verma Stores'));
    await tester.pumpAndSettle();
    expect(app.location, '/home');
    expect(app.backend.lastRequest('GET', '/v1/iam/permissions').headers['X-Business-Id'], 'b2');
    // Home names the business it is in.
    expect(find.text('Verma Stores'), findsOneWidget);
  });
}
