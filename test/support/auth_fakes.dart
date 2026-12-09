import 'package:dispatchpay/core/auth/session.dart';
import 'package:dispatchpay/core/errors/app_failure.dart';
import 'package:dispatchpay/features/auth/data/device_identity.dart';
import 'package:dispatchpay/features/auth/data/email_sign_in.dart';

class FakeClock {
  FakeClock(this.now);

  DateTime now;

  DateTime call() => now;

  void advance(Duration by) => now = now.add(by);
}

class FakeDevice implements DeviceIdentitySource {
  @override
  Future<DeviceIdentity> load() async => const DeviceIdentity(id: 'device-1234', name: 'realme RMX3241');
}

Session testSession(DateTime now, {String user = 'u1', String sid = 's1'}) => Session(
  userId: user,
  sessionId: sid,
  accessToken: 'A1',
  accessTokenExpiresAt: now.add(const Duration(minutes: 15)),
  refreshToken: 'R1',
  refreshTokenExpiresAt: now.add(const Duration(days: 30)),
);

/// Scripted sign-in method: the code "123456" is correct.
class FakeEmailSignIn implements EmailSignInMethod {
  FakeEmailSignIn(this.clock);

  final FakeClock clock;
  final sent = <EmailAddress>[];
  final verified = <String>[];
  AppFailure? nextSendFailure;
  AppFailure? nextVerifyFailure;

  /// Returned with each challenge, as the backend does during development.
  String? devCode;

  @override
  Future<OtpChallenge> sendCode(EmailAddress email) async {
    final failure = nextSendFailure;
    nextSendFailure = null;
    if (failure != null) throw failure;
    sent.add(email);
    final now = clock();
    return OtpChallenge(
      email: email,
      sentAt: now,
      resendAvailableAt: now.add(const Duration(seconds: 30)),
      expiresAt: now.add(const Duration(minutes: 5)),
      devCode: devCode,
    );
  }

  @override
  Future<Session> verify(OtpChallenge challenge, String code) async {
    verified.add(code);
    final failure = nextVerifyFailure;
    nextVerifyFailure = null;
    if (failure != null) throw failure;
    if (code != '123456') throw const AppFailure(kind: FailureKind.unauthenticated, code: ErrorCodes.invalidOtp);
    return testSession(clock());
  }
}
