import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:dispatchpay/core/api/api_client.dart';
import 'package:dispatchpay/core/api/generated/clients/m01_identity_access_client.dart';
import 'package:dispatchpay/core/auth/session.dart';
import 'package:dispatchpay/core/auth/session_controller.dart';
import 'package:dispatchpay/core/config/app_config.dart';
import 'package:dispatchpay/core/errors/app_failure.dart';
import 'package:dispatchpay/core/time/clock.dart';
import 'package:dispatchpay/features/auth/data/auth_providers.dart';
import 'package:dispatchpay/features/auth/data/email_sign_in.dart';
import 'package:dispatchpay/features/auth/presentation/sign_in_controller.dart';
import 'package:dispatchpay/features/profile/data/mobile_number.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../support/auth_fakes.dart';
import '../../support/fake_adapter.dart';

final _start = DateTime.utc(2026, 12, 8, 9);

void main() {
  group('EmailAddress', () {
    test('accepts addresses, trimmed', () {
      expect(EmailAddress.tryParse('  asha@example.com ')?.value, 'asha@example.com');
      expect(EmailAddress.tryParse('a.b+tag@mail.co.in')?.value, 'a.b+tag@mail.co.in');
    });

    test('refuses what is not an address', () {
      for (final input in ['', 'asha', 'asha@', '@example.com', 'asha@example', 'as ha@example.com']) {
        expect(EmailAddress.tryParse(input), isNull, reason: input);
      }
      expect(EmailAddress.tryParse('${'a' * 315}@x.com'), isNull, reason: 'over 320 characters');
    });
  });

  group('IndianMobile', () {
    test('accepts the ways people type a number', () {
      for (final input in ['9912345678', '+91 99123 45678', '919912345678', '09912345678', '99123-45678']) {
        expect(IndianMobile.tryParse(input)?.national, '9912345678', reason: input);
      }
      final mobile = IndianMobile.tryParse('9912345678')!;
      expect(mobile.e164, '+919912345678');
      expect(mobile.display, '+91 99123 45678');
    });

    test('refuses what is not an Indian mobile', () {
      for (final input in ['', '12345', '5912345678', '99123456789', '+14155550100', 'abcdefghij']) {
        expect(IndianMobile.tryParse(input), isNull, reason: input);
      }
    });
  });

  group('SignInController', () {
    late FakeClock clock;
    late FakeEmailSignIn method;
    late MemorySessionStore store;
    late ProviderContainer container;

    setUp(() async {
      clock = FakeClock(_start);
      method = FakeEmailSignIn(clock);
      store = MemorySessionStore();
      container = ProviderContainer(
        overrides: [
          clockProvider.overrideWithValue(clock.call),
          sessionStoreProvider.overrideWithValue(store),
          signInMethodProvider.overrideWithValue(method),
        ],
      );
      addTearDown(container.dispose);
      container.read(sessionControllerProvider);
      await Future<void>.delayed(Duration.zero); // session restore
    });

    SignInController controller() => container.read(signInControllerProvider.notifier);
    SignInState state() => container.read(signInControllerProvider);

    test('an invalid email is refused locally', () async {
      await controller().sendCode('asha@');
      expect(state().failure?.code, ErrorCodes.invalidEmail);
      expect(method.sent, isEmpty);
    });

    test('a correct code opens the session and resets the flow', () async {
      await controller().sendCode(' asha@example.com ');
      expect(state().step, SignInStep.code);
      expect(method.sent.single.value, 'asha@example.com');

      await controller().verify('123456');
      expect(container.read(sessionControllerProvider).status, SessionStatus.signedIn);
      expect(store.session?.userId, 'u1');
      expect(state().step, SignInStep.email);
    });

    test('resend only after the cooldown', () async {
      await controller().sendCode('asha@example.com');
      clock.advance(const Duration(seconds: 29));
      await controller().resend();
      expect(method.sent, hasLength(1));

      clock.advance(const Duration(seconds: 1));
      await controller().resend();
      expect(method.sent, hasLength(2));
      expect(state().codeResent, isTrue);
    });

    test('five wrong codes require a new code; a new code resets the count', () async {
      await controller().sendCode('asha@example.com');
      for (var i = 0; i < 5; i++) {
        await controller().verify('000000');
      }
      expect(state().attemptsExhausted, isTrue);
      expect(state().attemptsLeft, 0);

      await controller().verify('123456');
      expect(method.verified, hasLength(5), reason: 'no sixth attempt is sent');

      clock.advance(const Duration(seconds: 30));
      await controller().resend();
      expect(state().wrongAttempts, 0);
      await controller().verify('123456');
      expect(container.read(sessionControllerProvider).status, SessionStatus.signedIn);
    });

    test('a 429 blocks sending until Retry-After has passed', () async {
      method.nextSendFailure = const AppFailure(
        kind: FailureKind.rateLimited,
        code: ErrorCodes.tooManyRequests,
        retryAfter: Duration(seconds: 45),
      );
      await controller().sendCode('asha@example.com');
      expect(state().blockedUntil, _start.add(const Duration(seconds: 45)));

      await controller().sendCode('asha@example.com');
      expect(method.sent, isEmpty, reason: 'still blocked');

      clock.advance(const Duration(seconds: 45));
      await controller().sendCode('asha@example.com');
      expect(method.sent, hasLength(1));
      expect(state().blockedUntil, isNull);
    });

    test('changing the email keeps a rate limit in force', () async {
      method.nextSendFailure = const AppFailure(kind: FailureKind.rateLimited, retryAfter: Duration(seconds: 30));
      await controller().sendCode('asha@example.com');
      controller().changeEmail();
      expect(state().blockedUntil, isNotNull);
    });

    test('an expired code is not sent', () async {
      await controller().sendCode('asha@example.com');
      clock.advance(const Duration(minutes: 5));
      await controller().verify('123456');
      expect(state().failure?.code, ErrorCodes.otpExpired);
      expect(method.verified, isEmpty);
    });

    test('incomplete codes are ignored', () async {
      await controller().sendCode('asha@example.com');
      await controller().verify('123');
      expect(method.verified, isEmpty);
    });
  });

  group('email OTP against the backend contract', () {
    test('sends the email and device, and honours the announced timings', () async {
      final adapter = FakeAdapter((o) async {
        if (o.path == '/v1/auth/otp/request') {
          return const FakeResponse(202, {'message': 'sent', 'expiresInSeconds': 300, 'resendAfterSeconds': 45});
        }
        return FakeResponse(200, _tokens());
      });
      final clock = FakeClock(_start);
      final method = BackendEmailOtp(client: _client(adapter), device: FakeDevice(), clock: clock.call);

      final challenge = await method.sendCode(EmailAddress.tryParse('asha@example.com')!);
      expect(_wire(adapter.requests.first.data), {'email': 'asha@example.com', 'deviceId': 'device-1234'});
      expect(challenge.resendAvailableAt, _start.add(const Duration(seconds: 45)));
      expect(challenge.expiresAt, _start.add(const Duration(minutes: 5)));
      expect(challenge.devCode, isNull, reason: 'a normal message is not a code');

      final session = await method.verify(challenge, '123456');
      expect(adapter.requests.last.path, '/v1/auth/otp/verify');
      expect(_wire(adapter.requests.last.data), {
        'email': 'asha@example.com',
        'code': '123456',
        'deviceId': 'device-1234',
        'deviceName': 'realme RMX3241',
      });
      expect(session.sessionId, 's1');
    });

    test('development: a code returned by /request is kept for autofill', () async {
      final adapter = FakeAdapter(
        (o) async => const FakeResponse(202, {'message': '106858', 'expiresInSeconds': 300, 'resendAfterSeconds': 30}),
      );
      final method = BackendEmailOtp(client: _client(adapter), device: FakeDevice(), clock: () => _start);
      final challenge = await method.sendCode(EmailAddress.tryParse('asha@example.com')!);
      expect(challenge.devCode, '106858');
      expect(devCodeFrom('If the address can receive email, a code has been sent'), isNull);
      expect(devCodeFrom('12ab56'), isNull);
    });

    test('INVALID_OTP becomes the wrong-code failure', () async {
      final adapter = FakeAdapter((o) async => FakeResponse(401, problem(401, 'INVALID_OTP')));
      final method = BackendEmailOtp(client: _client(adapter), device: FakeDevice(), clock: () => _start);
      final challenge = OtpChallenge(
        email: EmailAddress.tryParse('asha@example.com')!,
        sentAt: _start,
        resendAvailableAt: _start,
        expiresAt: _start.add(const Duration(minutes: 5)),
      );
      final error = await method.verify(challenge, '000000').then<Object?>((_) => null, onError: (Object e) => e);
      expect(AppFailure.from(error!).code, ErrorCodes.invalidOtp);
    });
  });

  group('SignOutService', () {
    Future<(ProviderContainer, FakeAdapter, MemorySessionStore)> signedIn(
      Future<FakeResponse> Function(RequestOptions) revoke,
    ) async {
      final adapter = FakeAdapter(revoke);
      final store = MemorySessionStore(testSession(_start));
      final container = ProviderContainer(
        overrides: [
          appConfigProvider.overrideWithValue(
            AppConfig.validate(flavor: 'prod', appEnv: 'prod', apiBaseUrl: 'https://api.example.com'),
          ),
          clockProvider.overrideWithValue(() => _start),
          sessionStoreProvider.overrideWithValue(store),
        ],
      );
      container.read(dioProvider).httpClientAdapter = adapter;
      addTearDown(container.dispose);
      container.read(sessionControllerProvider);
      await Future<void>.delayed(Duration.zero);
      return (container, adapter, store);
    }

    test('this device: revokes CURRENT and signs out locally', () async {
      final (container, adapter, store) = await signedIn(
        (o) async => const FakeResponse(200, {
          'revokedSessionIds': ['s1'],
        }),
      );
      await container.read(signOutServiceProvider).signOut(SignOutScope.thisDevice);
      expect(_wire(adapter.requests.single.data), containsPair('scope', 'CURRENT'));
      expect(adapter.requests.single.headers['Authorization'], 'Bearer A1');
      expect(store.session, isNull);
      expect(container.read(sessionControllerProvider).signOutReason, SignOutReason.userRequested);
    });

    test('this device: still signs out locally when offline', () async {
      final (container, _, store) = await signedIn(
        (o) async => throw DioException.connectionError(requestOptions: o, reason: 'offline'),
      );
      await container.read(signOutServiceProvider).signOut(SignOutScope.thisDevice);
      expect(store.session, isNull);
    });

    test('all devices: revokes ALL; a failure keeps the user signed in', () async {
      final (container, adapter, store) = await signedIn(
        (o) async => throw DioException.connectionError(requestOptions: o, reason: 'offline'),
      );
      await expectLater(container.read(signOutServiceProvider).signOut(SignOutScope.allDevices), throwsA(anything));
      expect(_wire(adapter.requests.single.data), containsPair('scope', 'ALL'));
      expect(store.session, isNotNull);
      expect(container.read(sessionControllerProvider).status, SessionStatus.signedIn);
    });
  });
}

M01IdentityAccessClient _client(FakeAdapter adapter) =>
    M01IdentityAccessClient(Dio(BaseOptions(baseUrl: 'https://api.example.com'))..httpClientAdapter = adapter);

Map<String, Object?> _tokens() => {
  'tokenType': 'Bearer',
  'accessToken': 'A1',
  'accessTokenExpiresAt': _start.add(const Duration(minutes: 15)).toIso8601String(),
  'refreshToken': 'R1',
  'refreshTokenExpiresAt': _start.add(const Duration(days: 30)).toIso8601String(),
  'userId': 'u1',
  'sessionId': 's1',
};

/// The body as it goes over the wire.
Object? _wire(Object? data) => jsonDecode(jsonEncode(data));
