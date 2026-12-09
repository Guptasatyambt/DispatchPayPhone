import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m01_identity_access_client.dart';
import '../../../core/api/generated/models/otp_request.dart';
import '../../../core/api/generated/models/otp_verify_request.dart';
import '../../../core/api/generated/models/token_response.dart';
import '../../../core/auth/session.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/time/clock.dart';
import 'device_identity.dart';

/// An email address as the user typed it, trimmed. Only the shape is checked
/// here; the backend decides the rest.
class EmailAddress {
  const EmailAddress._(this.value);

  /// Longest address the backend accepts.
  static const maxLength = 320;

  static final _shape = RegExp(r'^[^\s@]+@[^\s@]+\.[^\s@]+$');

  final String value;

  static EmailAddress? tryParse(String input) {
    final trimmed = input.trim();
    if (trimmed.length > maxLength || !_shape.hasMatch(trimmed)) return null;
    return EmailAddress._(trimmed);
  }

  @override
  bool operator ==(Object other) => other is EmailAddress && other.value == value;

  @override
  int get hashCode => value.hashCode;

  @override
  String toString() => value;
}

/// DEVELOPMENT ONLY. While the backend returns the code in the
/// `/v1/auth/otp/request` response (its `message` is then just the digits),
/// the app fills it in and signs in by itself. Set to false, or delete this
/// and [OtpChallenge.devCode], when the backend stops sending it.
const devOtpAutofill = true;

final _codeOnly = RegExp(r'^\d{4,8}$');

/// The code from a request response, when the backend sent one (see [devOtpAutofill]).
String? devCodeFrom(String? message) =>
    devOtpAutofill && message != null && _codeOnly.hasMatch(message) ? message : null;

/// A code was emailed; what is needed to check it and to resend it.
class OtpChallenge {
  const OtpChallenge({
    required this.email,
    required this.sentAt,
    required this.resendAvailableAt,
    required this.expiresAt,
    this.devCode,
  });

  final EmailAddress email;
  final DateTime sentAt;
  final DateTime resendAvailableAt;
  final DateTime expiresAt;

  /// The code itself, only while the backend sends it for development (see [devOtpAutofill]).
  final String? devCode;

  /// Wrong codes allowed before a new code is needed (the backend's limit).
  /// The backend answers every wrong code the same way, so the app counts.
  static const maxAttempts = 5;
}

/// Emails a sign-in code and turns the code into a [Session]. Signing in with
/// a new address creates the account (sign-up and sign-in are one flow).
abstract interface class EmailSignInMethod {
  Future<OtpChallenge> sendCode(EmailAddress email);

  Future<Session> verify(OtpChallenge challenge, String code);
}

Session sessionFromTokens(TokenResponse tokens) {
  final accessToken = tokens.accessToken;
  final refreshToken = tokens.refreshToken;
  final userId = tokens.userId;
  final sessionId = tokens.sessionId;
  final accessExpires = tokens.accessTokenExpiresAt;
  final refreshExpires = tokens.refreshTokenExpiresAt;
  if (accessToken == null ||
      refreshToken == null ||
      userId == null ||
      sessionId == null ||
      accessExpires == null ||
      refreshExpires == null) {
    throw const AppFailure(kind: FailureKind.unexpected, detail: 'Token response is missing fields');
  }
  return Session(
    userId: userId,
    sessionId: sessionId,
    accessToken: accessToken,
    accessTokenExpiresAt: accessExpires.toUtc(),
    refreshToken: refreshToken,
    refreshTokenExpiresAt: refreshExpires.toUtc(),
  );
}

/// The backend emails and checks the code. Its dev profile prints the code in
/// the backend console instead of sending an email.
class BackendEmailOtp implements EmailSignInMethod {
  BackendEmailOtp({required M01IdentityAccessClient client, required DeviceIdentitySource device, required Clock clock})
    : _client = client,
      _device = device,
      _clock = clock;

  final M01IdentityAccessClient _client;
  final DeviceIdentitySource _device;
  final Clock _clock;

  @override
  Future<OtpChallenge> sendCode(EmailAddress email) async {
    final device = await _device.load();
    final accepted = await _client.authRequestOtp(
      body: OtpRequest(email: email.value, deviceId: device.id),
    );
    final now = _clock();
    return OtpChallenge(
      email: email,
      sentAt: now,
      resendAvailableAt: now.add(Duration(seconds: accepted.resendAfterSeconds ?? 30)),
      expiresAt: now.add(Duration(seconds: accepted.expiresInSeconds ?? 300)),
      devCode: devCodeFrom(accepted.message),
    );
  }

  @override
  Future<Session> verify(OtpChallenge challenge, String code) async {
    final device = await _device.load();
    final tokens = await _client.authVerifyOtp(
      body: OtpVerifyRequest(email: challenge.email.value, code: code, deviceId: device.id, deviceName: device.name),
    );
    return sessionFromTokens(tokens);
  }
}

final signInMethodProvider = Provider<EmailSignInMethod>(
  (ref) => BackendEmailOtp(
    client: ref.watch(apiProvider).m01IdentityAccess,
    device: ref.watch(deviceIdentitySourceProvider),
    clock: ref.watch(clockProvider),
  ),
);
