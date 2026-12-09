import 'dart:async';

import 'package:dio/dio.dart';

import '../auth/session.dart';
import '../errors/app_failure.dart';
import 'generated/clients/m01_identity_access_client.dart';
import 'generated/models/refresh_request.dart';

/// What the refresher needs from the session owner.
abstract interface class SessionAccess {
  Session? get current;
  Future<void> replaceTokens(Session rotated);
  Future<void> expire();
}

/// Thrown when the backend no longer accepts the refresh token. The session
/// has been expired by the time this reaches a caller.
class RefreshRejected implements Exception {
  const RefreshRejected(this.failure);

  final AppFailure failure;
}

/// Rotates the token pair, at most one call at a time.
///
/// Refresh tokens are single-use and the backend revokes the whole session
/// when one is reused, so concurrent 401s must share one refresh rather than
/// race. Uses its own [Dio] without the auth interceptor to avoid loops.
class TokenRefresher {
  TokenRefresher({required Dio bareDio, required SessionAccess session})
    : _client = M01IdentityAccessClient(bareDio),
      _session = session;

  final M01IdentityAccessClient _client;
  final SessionAccess _session;
  Future<Session>? _inFlight;

  /// Returns a session whose access token is newer than [basis]'s.
  ///
  /// If another caller already rotated past [basis], returns the current
  /// session without calling the backend.
  Future<Session> refresh(Session basis) {
    final current = _session.current;
    if (current == null || current.sessionId != basis.sessionId) {
      return Future.error(const RefreshRejected(AppFailure(kind: FailureKind.unauthenticated)));
    }
    if (current.refreshToken != basis.refreshToken) return Future.value(current);
    return _inFlight ??= _rotate(current).whenComplete(() => _inFlight = null);
  }

  Future<Session> _rotate(Session current) async {
    try {
      final response = await _client.authRefresh(body: RefreshRequest(refreshToken: current.refreshToken));
      final rotated = current.rotated(
        accessToken: response.accessToken!,
        accessTokenExpiresAt: response.accessTokenExpiresAt!,
        refreshToken: response.refreshToken!,
        refreshTokenExpiresAt: response.refreshTokenExpiresAt!,
      );
      await _session.replaceTokens(rotated);
      return rotated;
    } on Object catch (error) {
      final failure = AppFailure.from(error);
      // Transport problems keep the session: the refresh token was probably not
      // consumed, and the user may simply be offline. A definite refusal ends it.
      final refused =
          failure.kind == FailureKind.unauthenticated ||
          failure.kind == FailureKind.forbidden ||
          failure.kind == FailureKind.validation ||
          failure.kind == FailureKind.notFound;
      if (refused) {
        await _session.expire();
        throw RefreshRejected(failure);
      }
      throw failure;
    }
  }
}
