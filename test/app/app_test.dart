import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/auth/session.dart';
import 'package:dispatchpay/core/auth/session_controller.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/core/l10n/l10n.dart';
import 'package:dispatchpay/core/tenancy/selected_business.dart';
import 'package:dispatchpay/core/ui/brand.dart';
import 'package:dispatchpay/features/orders/presentation/sales_dashboard.dart';
import 'package:dispatchpay/features/payments/presentation/payments_dashboard.dart';
import 'package:dispatchpay/features/shell/app_shell.dart';
import 'package:dispatchpay/features/shell/more_screen.dart';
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
    // Home: the brand in the app bar, the business, a greeting and the overview.
    expect(find.byType(BrandWordmark), findsOneWidget);
    expect(find.text('Sharma Traders'), findsOneWidget);
    expect(find.text("Here's your business overview"), findsOneWidget);
    expect(find.text('Orders to confirm'), findsOneWidget);
    expect(find.text('Quick actions'), findsOneWidget);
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
    // Tall enough that the lazily built pages and menus lay out every item.
    tester.view.physicalSize = const Size(1080, 8000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    final en = await _en();
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    var badges = 0;

    final tabBar = find.byType(AppBottomTabs);
    final tabLabels = tester.widgetList<Text>(find.descendant(of: tabBar, matching: find.byType(Text)));
    expect(tabLabels.map((t) => t.data), ['Home', 'Payments', 'Sales', 'More']);
    Future<void> openTab(String label) async {
      await tester.tap(find.descendant(of: tabBar, matching: find.text(label)));
      await tester.pumpAndSettle();
    }

    // Payments: each payment screen is a tile; all money is "See all".
    await openTab('Payments');
    expect(app.location, AppTab.payments.path);
    final payments = find.byType(PaymentsDashboard);
    for (final feature in AppFeature.values.where((f) => f.section == NavSection.payments)) {
      if (feature == AppFeature.payments) continue;
      expect(
        find.descendant(of: payments, matching: find.text(PaymentsDashboard.actionLabel(en, feature))),
        findsOneWidget,
        reason: feature.name,
      );
    }

    // Sales: orders, dispatches and returns as actions.
    await openTab('Sales');
    expect(app.location, AppTab.sales.path);
    final sales = find.byType(SalesDashboard);
    for (final label in ['New order', 'Dispatch order', 'Process return', 'Sales report', 'Recent orders']) {
      expect(
        find.descendant(of: sales, matching: find.text(label)),
        findsOneWidget,
        reason: label,
      );
    }

    // More: the screens its groups list, each in its group.
    await openTab('More');
    expect(app.location, AppTab.more.path);
    final more = find.byType(MoreScreen);
    final onMore = [for (final (_, features) in MoreScreen.groups) for (final (feature, _) in features) feature];
    for (final feature in onMore) {
      expect(
        find.descendant(of: more, matching: find.text(feature.label(en))),
        findsWidgets, // "Invoices" is also its group's title.
        reason: feature.name,
      );
    }
    badges += tester.widgetList(find.descendant(of: more, matching: find.text('Future update'))).length;

    // Side menu: the main places.
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    final drawer = find.byType(Drawer);
    for (final label in [
      'Home',
      'Payments',
      'Invoices',
      'Sales',
      'Inventory',
      'Customers',
      'Godowns',
      'Reports & insights',
      'Settings',
      'All features',
      'About DispatchPay',
      'Sign out',
    ]) {
      expect(
        find.descendant(of: drawer, matching: find.text(label)),
        findsOneWidget,
        reason: label,
      );
    }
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
    final account = AppFeature.values.where((f) => f.section.placement == NavPlacement.account);
    expect(badges, [...onMore, ...account].where((f) => !f.available).length);
    Navigator.of(tester.element(sheet)).pop();
    await tester.pumpAndSettle();

    app.container.read(routerProvider).go(AppFeature.ownershipTransfer.path);
    await tester.pumpAndSettle();
    expect(
      find.text('This is a future update. Ownership transfer will be available in an upcoming version of DispatchPay.'),
      findsOneWidget,
    );
  });

  testWidgets('a tile opens its screen, and back returns to the tab', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    await tester.tap(find.descendant(of: find.byType(AppBottomTabs), matching: find.text('Payments')));
    await tester.pumpAndSettle();
    // The last tile: scroll the row to it first.
    await tester.ensureVisible(find.text('Payment claim'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('Payment claim'));
    await tester.pumpAndSettle();
    expect(app.location, AppFeature.paymentClaims.path);
    expect(find.byType(AppBottomTabs), findsOneWidget, reason: 'the tabs stay');
    await tester.tap(find.byType(BackButton));
    await tester.pumpAndSettle();
    expect(app.location, AppTab.payments.path);
  });

  testWidgets('a worker only sees the tabs and blocks they may use', (tester) async {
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
    expect(tabLabels.map((t) => t.data), ['Home', 'Sales', 'More']);
    expect(app.location, '/home');
    expect(find.text('Orders to confirm'), findsOneWidget);
    // Dispatches, invoices and creating orders need other permissions.
    expect(find.text('Dispatches pending'), findsNothing);
    expect(find.text('Invoices due'), findsNothing);
    expect(find.text('Quick actions'), findsNothing);

    await tester.tap(find.descendant(of: tabBar, matching: find.text('Sales')));
    await tester.pumpAndSettle();
    expect(app.location, AppTab.sales.path);
    expect(find.text('Recent orders'), findsOneWidget);
    expect(find.text('Dispatch order'), findsNothing);
  });

  testWidgets('a worker with nothing on Home is pointed to the menu', (tester) async {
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
    final tabBar = find.byType(AppBottomTabs);
    final tabLabels = tester.widgetList<Text>(find.descendant(of: tabBar, matching: find.byType(Text)));
    expect(tabLabels.map((t) => t.data), ['Home', 'More']);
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

  testWidgets("back from a screen returns to its tab's page, and from there to Home", (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    final router = app.container.read(routerProvider);
    for (final (location, pages) in [
      (AppFeature.orders.path, [AppTab.sales.path, '/home']),
      (AppFeature.paymentClaims.path, [AppTab.payments.path, '/home']),
      (AppFeature.workers.path, [AppTab.more.path, '/home']),
      ('/settings', [AppTab.more.path, '/home']),
      ('/businesses', ['/home']),
    ]) {
      router.go(location);
      await tester.pumpAndSettle();
      expect(app.location, location);
      for (final page in pages) {
        await tester.binding.handlePopRoute();
        await tester.pumpAndSettle();
        expect(app.location, page, reason: 'back from $location');
      }
    }
  });

  testWidgets('back with the side menu open closes the menu and stays', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    app.container.read(routerProvider).go(AppTab.more.path);
    await tester.pumpAndSettle();
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();
    expect(find.byType(Drawer), findsOneWidget);
    await tester.binding.handlePopRoute();
    await tester.pumpAndSettle();
    expect(find.byType(Drawer), findsNothing);
    expect(app.location, AppTab.more.path);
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
    expect(find.text('यह रहा आपके व्यापार का हाल'), findsOneWidget);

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
