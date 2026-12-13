import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/auth/session.dart';
import 'package:dispatchpay/core/auth/session_controller.dart';
import 'package:dispatchpay/core/features/feature_registry.dart';
import 'package:dispatchpay/core/l10n/l10n.dart';
import 'package:dispatchpay/core/tenancy/selected_business.dart';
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
    expect(find.text('Welcome to DispatchPay'), findsOneWidget);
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

  testWidgets('an owner sees every feature, and the future ones are badged', (tester) async {
    // Tall enough that the lazily built menu lays out every item.
    tester.view.physicalSize = const Size(1080, 8000);
    tester.view.devicePixelRatio = 1;
    addTearDown(tester.view.reset);
    await pumpApp(tester, session: harnessSession(), selected: 'b1');
    await tester.tap(find.byTooltip('Open navigation menu'));
    await tester.pumpAndSettle();

    for (final feature in AppFeature.values) {
      expect(find.text(feature.label(await _en())), findsWidgets, reason: feature.name);
    }
    final unavailable = AppFeature.values.where((f) => !f.available).length;
    expect(find.text('Future update'), findsNWidgets(unavailable));

    await tester.tap(find.text('Reports'));
    await tester.pumpAndSettle();
    expect(
      find.text('This is a future update. Reports will be available in an upcoming version of DispatchPay.'),
      findsOneWidget,
    );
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

  testWidgets('back from any menu screen returns to Home', (tester) async {
    final app = await pumpApp(tester, session: harnessSession(), selected: 'b1');
    final router = app.container.read(routerProvider);
    for (final location in [AppFeature.orders.path, '/settings', '/businesses']) {
      router.go(location);
      await tester.pumpAndSettle();
      expect(app.location, location);
      await tester.binding.handlePopRoute();
      await tester.pumpAndSettle();
      expect(app.location, '/home', reason: 'back from $location');
    }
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
    expect(find.text('DispatchPay में आपका स्वागत है'), findsOneWidget);

    app.container.read(routerProvider).go(AppFeature.reports.path);
    await tester.pumpAndSettle();
    expect(find.text('यह एक आगामी अपडेट है। रिपोर्ट DispatchPay के अगले वर्ज़न में उपलब्ध होगा।'), findsOneWidget);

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
