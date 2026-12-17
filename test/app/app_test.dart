import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/auth/session.dart';
import 'package:dispatchpay/core/auth/session_controller.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/core/l10n/l10n.dart';
import 'package:dispatchpay/core/tenancy/selected_business.dart';
import 'package:dispatchpay/features/shell/app_shell.dart';
import 'package:dispatchpay/features/shell/section_hub_screen.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../support/app_harness.dart';

void main() {
  group('redirectFor', () {
    test('keeps users where their session allows', () {
      expect(redirectFor(SessionStatus.restoring, '/home'), '/');
      expect(redirectFor(SessionStatus.signedOut, '/home'), '/sign-in');
      expect(redirectFor(SessionStatus.signedOut, '/f/orders'), '/sign-in');
      expect(redirectFor(SessionStatus.signedOut, '/join'), '/sign-in');
      expect(redirectFor(SessionStatus.signedOut, '/sign-in'), isNull);
    });

    test('signed in: business screens need a selected business', () {
      expect(redirectFor(SessionStatus.signedIn, '/sign-in', hasBusiness: true), '/home');
      expect(redirectFor(SessionStatus.signedIn, '/', hasBusiness: true), '/home');
      expect(redirectFor(SessionStatus.signedIn, '/sign-in'), '/businesses');
      expect(redirectFor(SessionStatus.signedIn, '/home'), '/businesses');
      expect(redirectFor(SessionStatus.signedIn, '/f/orders'), '/businesses');
      expect(redirectFor(SessionStatus.signedIn, '/settings'), '/businesses');
      expect(redirectFor(SessionStatus.signedIn, '/businesses'), isNull);
      expect(redirectFor(SessionStatus.signedIn, '/businesses/new'), isNull);
      expect(redirectFor(SessionStatus.signedIn, '/join'), isNull);
      expect(redirectFor(SessionStatus.signedIn, '/f/orders', hasBusiness: true), isNull);
      expect(redirectFor(SessionStatus.signedIn, '/businesses', hasBusiness: true), isNull);
    });

    test('a waiting invite link opens the join screen once signed in', () {
      expect(redirectFor(SessionStatus.signedIn, '/home', hasBusiness: true, pendingInvite: true), '/join');
      expect(redirectFor(SessionStatus.signedIn, '/sign-in', pendingInvite: true), '/join');
      expect(redirectFor(SessionStatus.signedIn, '/join', pendingInvite: true), isNull);
      expect(redirectFor(SessionStatus.signedOut, '/home', pendingInvite: true), '/sign-in');
    });
  });

  testWidgets('without a saved session the app opens sign-in', (tester) async {
    await pumpApp(tester);
    expect(find.text('Sign in'), findsWidgets);
  });

  testWidgets('with a saved session and business the app opens that business', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    expect(app.location, '/home');
    // Home is the Payments tab: its screens as buttons over the money received.
    expect(find.text('Payments received'), findsOneWidget);
    expect(find.text('Payment claims'), findsOneWidget);
    expect(find.text('Sharma Traders'), findsOneWidget);
    expect(app.backend.lastRequest('GET', '/v1/iam/permissions').headers['X-Business-Id'], 'b1');
  });

  testWidgets('a saved session whose refresh token expired is discarded', (tester) async {
    final expired = Session(
      userId: 'u1',
      sessionId: 's1',
      accessToken: 'A',
      accessTokenExpiresAt: harnessNow.subtract(const Duration(days: 40)),
      refreshToken: 'R',
      refreshTokenExpiresAt: harnessNow.subtract(const Duration(days: 1)),
    );
    await pumpApp(tester, session: expired);
    expect(find.text('Sign in'), findsWidgets);
  });

  testWidgets('an owner sees every feature in its place, and the future ones are badged', (tester) async {
    // Tall enough that the lazily built menu lays out every item.
    tester.view.physicalSize = const Size(1080, 8000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final en = await _en();
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    var badges = 0;

    // Bottom tabs, in order; each hub shows its section's screens as buttons.
    final tabBar = find.byType(AppBottomTabs);
    final tabLabels = tester.widgetList<Text>(find.descendant(of: tabBar, matching: find.byType(Text)));
    expect(tabLabels.map((t) => t.data), ['Payments', 'Invoices', 'Sales', 'Insights']);
    for (final section in NavSection.bottomTabs) {
      await tester.tap(find.descendant(of: tabBar, matching: find.text(section.label(en))));
      await tester.pumpAndSettle();
      final hub = find.byType(SectionHubScreen);
      for (final feature in AppFeature.values.where((f) => f.section == section)) {
        expect(
          find.descendant(of: hub, matching: find.text(feature.label(en))),
          findsWidgets,
          reason: feature.name,
        );
      }
      badges += tester.widgetList(find.descendant(of: hub, matching: find.text('Future update'))).length;
    }
    // Activity history is one of the Insights screens.
    expect(find.text('Activity history'), findsOneWidget);

    // Side menu: master data, inventory and team only.
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    final drawer = find.byType(Drawer);
    for (final feature in AppFeature.values) {
      final inDrawer = feature.section.placement == NavPlacement.drawer;
      expect(
        find.descendant(of: drawer, matching: find.text(feature.label(en))),
        inDrawer ? findsOneWidget : findsNothing,
        reason: feature.name,
      );
    }
    badges += tester.widgetList(find.descendant(of: drawer, matching: find.text('Future update'))).length;
    Navigator.of(tester.element(drawer)).pop();
    await tester.pumpAndSettle();

    // Account menu at the top right.
    await tester.tap(find.byTooltip('Account'));
    await tester.pumpAndSettle();
    final sheet = find.byType(BottomSheet);
    for (final feature in AppFeature.values.where((f) => f.section.placement == NavPlacement.account)) {
      expect(
        find.descendant(of: sheet, matching: find.text(feature.label(en))),
        findsOneWidget,
        reason: feature.name,
      );
    }
    badges += tester.widgetList(find.descendant(of: sheet, matching: find.text('Future update'))).length;
    expect(badges, AppFeature.values.where((f) => !f.available).length);
    Navigator.of(tester.element(sheet)).pop();
    await tester.pumpAndSettle();

    app.container.read(routerProvider).go(AppFeature.ownershipTransfer.path);
    await tester.pumpAndSettle();
    expect(
      find.text('This is a future update. Ownership transfer will be available in an upcoming version of DispatchPay.'),
      findsOneWidget,
    );
  });

  testWidgets('a hub button opens its screen, and back returns to the hub', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    await tester.tap(find.text('Payment claims'));
    await tester.pumpAndSettle();
    expect(app.location, AppFeature.paymentClaims.path);
    expect(find.byType(AppBottomTabs), findsOneWidget, reason: 'the tabs stay');
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(app.location, '/home');
  });

  testWidgets('a worker only sees the tabs they may use; the first is Home', (tester) async {
    final app = await pumpApp(
      tester,
      session: harnessSession(),
      selected: 'b1',
      backend: FakeBackend(
        memberships: [membership('b1', 'Sharma Traders', role: 'WORKER')],
        workerPermissions: {
          'b1': ['ORDER_READ', 'AUDIT_READ'],
        },
      ),
    );
    final tabBar = find.byType(AppBottomTabs);
    final tabLabels = tester.widgetList<Text>(find.descendant(of: tabBar, matching: find.byType(Text)));
    expect(tabLabels.map((t) => t.data), ['Sales', 'Insights']);
    expect(app.location, '/home');
    expect(find.text('Recent orders'), findsOneWidget);
    // Dispatches and returns need other permissions.
    expect(find.text('Dispatches'), findsNothing);

    await tester.tap(find.descendant(of: tabBar, matching: find.text('Insights')));
    await tester.pumpAndSettle();
    expect(app.location, NavSection.insights.hubPath);
    expect(find.text('Recent activity'), findsOneWidget);
  });

  testWidgets('a worker with no tab sees no bottom bar and is pointed to the menu', (tester) async {
    await pumpApp(
      tester,
      session: harnessSession(),
      selected: 'b1',
      backend: FakeBackend(
        memberships: [membership('b1', 'Sharma Traders', role: 'WORKER')],
        workerPermissions: {
          'b1': ['PRODUCT_READ'],
        },
      ),
    );
    // Insights has nothing this worker may open, and notifications are every member's: hidden too.
    expect(find.byType(AppBottomTabs), findsNothing);
    expect(find.text('Use the menu to open the screens you have access to.'), findsOneWidget);
  });

  testWidgets('the account menu opens settings', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    await tester.tap(find.byTooltip('Account'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Settings'));
    await tester.pumpAndSettle();
    expect(app.location, '/settings');
  });

  testWidgets('available features without a screen yet show the pending message', (tester) async {
    // Every available feature has its screen now; take one away to see the fallback.
    final screen = featureScreens.remove(AppFeature.audit)!;
    addTearDown(() => featureScreens[AppFeature.audit] = screen);
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    app.container.read(routerProvider).go(AppFeature.audit.path);
    await tester.pumpAndSettle();
    expect(find.text('This screen is being built and arrives in a later milestone of this release.'), findsOneWidget);
  });

  testWidgets('back from a tab screen returns to its hub, from anywhere else to Home', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    final router = app.container.read(routerProvider);
    for (final (location, hubs) in [
      (AppFeature.orders.path, [NavSection.sales.hubPath, '/home']),
      (AppFeature.paymentClaims.path, ['/home']),
      (AppFeature.workers.path, ['/home']),
      ('/settings', ['/home']),
      ('/businesses', ['/home']),
    ]) {
      router.go(location);
      await tester.pumpAndSettle();
      expect(app.location, location);
      for (final hub in hubs) {
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(app.location, hub, reason: 'back from $location');
      }
    }
  });

  testWidgets('back with the side menu open closes the menu and stays', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    app.container.read(routerProvider).go(AppFeature.workers.path);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(find.byType(Drawer), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(Drawer), findsNothing);
    expect(app.location, AppFeature.workers.path);
  });

  testWidgets('the microphone opens voice commands for those who may use them', (tester) async {
    await pumpApp(tester, session: harnessSession(), selected: 'b1');
    await tester.tap(find.byTooltip('Voice command'));
    await tester.pumpAndSettle();
    expect(find.text('Send'), findsOneWidget);
  });

  testWidgets('a worker without voice commands sees no microphone', (tester) async {
    await pumpApp(
      tester,
      session: harnessSession(),
      selected: 'b1',
      backend: FakeBackend(
        memberships: [membership('b1', 'Sharma Traders', role: 'WORKER')],
        workerPermissions: {
          'b1': ['ORDER_READ'],
        },
      ),
    );
    expect(find.byTooltip('Voice command'), findsNothing);
  });

  testWidgets('Hindi is used when chosen, and the choice is remembered', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1', prefs: {'app.language': 'hi'});
    expect(find.text('प्राप्त भुगतान'), findsOneWidget);

    app.container.read(routerProvider).go(AppFeature.ownershipTransfer.path);
    await tester.pumpAndSettle();
    expect(
      find.text('यह एक आगामी अपडेट है। मालिकाना हक़ ट्रांसफ़र DispatchPay के अगले वर्ज़न में उपलब्ध होगा।'),
      findsOneWidget,
    );

    await app.container.read(languageProvider.notifier).select(AppLanguage.english);
    await tester.pumpAndSettle();
    expect(find.textContaining('This is a future update.'), findsOneWidget);
    expect(app.container.read(sharedPreferencesProvider).getString('app.language'), 'en');
  });

  testWidgets('session expiry runs the cleanup hooks and returns to sign-in with the reason', (tester) async {
    var wiped = false;
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1', hooks: [() async => wiped = true]);

    await app.container.read(sessionControllerProvider.notifier).expire();
    await tester.pumpAndSettle();

    expect(wiped, isTrue);
    expect(app.container.read(selectedBusinessProvider), isNull, reason: 'no business without a user');
    expect(app.location, '/sign-in');
    expect(find.text('Your session has ended. Please sign in again.'), findsOneWidget);
  });

  testWidgets('every feature has a label in both languages', (tester) async {
    final en = await _en();
    final hi = await AppLocalizations.delegate.load(const Locale('hi'));
    for (final feature in AppFeature.values) {
      expect(feature.label(en), isNotEmpty);
      expect(feature.label(hi), isNot(feature.label(en)), reason: '${feature.name} untranslated');
    }
  });
}

Future<AppLocalizations> _en() => AppLocalizations.delegate.load(const Locale('en'));
