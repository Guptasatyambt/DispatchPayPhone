import 'package:dispatchpay/app/router.dart';
import 'package:dispatchpay/core/errors/app_failure.dart';
import 'package:dispatchpay/features/auth/data/email_sign_in.dart';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/app_harness.dart';
import '../../support/auth_fakes.dart';

void main() {
  late FakeClock clock;
  late FakeEmailSignIn method;

  Future<AppHarness> pumpSignIn(WidgetTester tester, {FakeBackend? backend}) {
    clock = FakeClock(DateTime.utc(2026, 12, 8, 9));
    method = FakeEmailSignIn(clock);
    return pumpApp(
      tester,
      backend: backend,
      clock: clock.call,
      overrides: [signInMethodProvider.overrideWithValue(method)],
    );
  }

  Future<void> tick(WidgetTester tester, int seconds) async {
    for (var i = 0; i < seconds; i++) {
      clock.advance(const Duration(seconds: 1));
      await tester.pump(const Duration(seconds: 1));
    }
  }

  testWidgets('email, code with resend timer and wrong attempts, then signed in', (tester) async {
    final app = await pumpSignIn(tester);

    await tester.enterText(find.byType(TextField), 'asha@example.com');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    expect(find.textContaining('We emailed a 6-digit code to asha@example.com.'), findsOneWidget);
    expect(find.text('Resend code in 0:30'), findsOneWidget);

    await tick(tester, 3);
    expect(find.text('Resend code in 0:27'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '000000');
    await tester.pumpAndSettle();
    expect(find.text('Incorrect code. 4 attempts left.'), findsOneWidget);

    await tick(tester, 27);
    await tester.tap(find.text('Resend code'));
    await tester.pumpAndSettle();
    expect(method.sent, hasLength(2));
    expect(find.text('Resend code in 0:30'), findsOneWidget);

    await tester.enterText(find.byType(TextField), '123456');
    await tester.pumpAndSettle();
    // An existing account with a mobile and no business chosen yet: the business list.
    expect(app.location, '/businesses');
  });

  testWidgets('a new account must add a mobile (not verified) before anything else', (tester) async {
    final app = await pumpSignIn(tester, backend: FakeBackend(memberships: [], mobile: null));
    await tester.enterText(find.byType(TextField), 'new.user@example.com');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    await tester.enterText(find.byType(TextField), '123456');
    await tester.pumpAndSettle();

    expect(app.location, '/profile/mobile');
    expect(find.text('Add your mobile number'), findsOneWidget);
    expect(find.byTooltip('Back'), findsNothing, reason: 'it cannot be skipped');

    // Nowhere else to go until it is saved.
    app.container.read(routerProvider).go('/businesses');
    await tester.pumpAndSettle();
    expect(app.location, '/profile/mobile');

    await tester.enterText(find.byType(TextField), '12345');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid 10-digit Indian mobile number.'), findsOneWidget);
    expect(app.backend.requests.where((r) => r.path == '/v1/iam/me/mobile'), isEmpty);

    await tester.enterText(find.byType(TextField), '9912345678');
    await tester.tap(find.text('Continue'));
    await tester.pumpAndSettle();

    final request = app.backend.lastRequest('PUT', '/v1/iam/me/mobile');
    expect(requestBody(request), {'mobile': '+919912345678'});
    expect(request.headers.containsKey('Idempotency-Key'), isFalse, reason: 'the endpoint takes none');
    expect(request.headers.containsKey('X-Business-Id'), isFalse);
    expect(app.location, '/businesses');
    expect(find.textContaining("You're not part of any business yet"), findsOneWidget);
  });

  testWidgets('development: the code returned by the backend is filled in and signs in', (tester) async {
    final app = await pumpSignIn(tester);
    method.devCode = '123456';
    await tester.enterText(find.byType(TextField), 'asha@example.com');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    expect(method.verified, ['123456']);
    expect(app.location, '/businesses');
  });

  testWidgets('too many requests shows a countdown and disables sending', (tester) async {
    await pumpSignIn(tester);
    method.nextSendFailure = const AppFailure(
      kind: FailureKind.rateLimited,
      code: ErrorCodes.tooManyRequests,
      retryAfter: Duration(seconds: 30),
    );

    await tester.enterText(find.byType(TextField), 'asha@example.com');
    await tester.tap(find.text('Send code'));
    await tester.pump();
    expect(find.text('Too many attempts. Try again in 0:30.'), findsOneWidget);

    await tick(tester, 30);
    expect(find.textContaining('Too many attempts'), findsNothing);
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    expect(method.sent, hasLength(1));
  });

  testWidgets('an invalid email is explained', (tester) async {
    await pumpSignIn(tester);
    await tester.enterText(find.byType(TextField), 'asha@example');
    await tester.tap(find.text('Send code'));
    await tester.pumpAndSettle();
    expect(find.text('Enter a valid email address.'), findsOneWidget);
    expect(method.sent, isEmpty);
  });
}
