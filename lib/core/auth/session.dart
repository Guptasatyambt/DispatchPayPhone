import 'dart:convert';

import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// A signed-in device session: the backend's token pair plus who it belongs to.
class Session {
  const Session({
    required this.userId,
    required this.sessionId,
    required this.accessToken,
    required this.accessTokenExpiresAt,
    required this.refreshToken,
    required this.refreshTokenExpiresAt,
  });

  final String userId;
  final String sessionId;
  final String accessToken;
  final DateTime accessTokenExpiresAt;
  final String refreshToken;
  final DateTime refreshTokenExpiresAt;

  /// Refresh a little before expiry so a request never leaves with a token
  /// that dies in flight.
  static const refreshMargin = Duration(seconds: 30);

  bool accessTokenExpiresSoon(DateTime now) => !now.isBefore(accessTokenExpiresAt.subtract(refreshMargin));

  bool refreshTokenExpired(DateTime now) => !now.isBefore(refreshTokenExpiresAt);

  /// The same session (same user and device session) with rotated tokens.
  Session rotated({
    required String accessToken,
    required DateTime accessTokenExpiresAt,
    required String refreshToken,
    required DateTime refreshTokenExpiresAt,
  }) => Session(
    userId: userId,
    sessionId: sessionId,
    accessToken: accessToken,
    accessTokenExpiresAt: accessTokenExpiresAt,
    refreshToken: refreshToken,
    refreshTokenExpiresAt: refreshTokenExpiresAt,
  );

  Map<String, Object?> toJson() => {
    'userId': userId,
    'sessionId': sessionId,
    'accessToken': accessToken,
    'accessTokenExpiresAt': accessTokenExpiresAt.toUtc().toIso8601String(),
    'refreshToken': refreshToken,
    'refreshTokenExpiresAt': refreshTokenExpiresAt.toUtc().toIso8601String(),
  };

  static Session? tryFromJson(Map<String, Object?> json) {
    try {
      return Session(
        userId: json['userId']! as String,
        sessionId: json['sessionId']! as String,
        accessToken: json['accessToken']! as String,
        accessTokenExpiresAt: DateTime.parse(json['accessTokenExpiresAt']! as String),
        refreshToken: json['refreshToken']! as String,
        refreshTokenExpiresAt: DateTime.parse(json['refreshTokenExpiresAt']! as String),
      );
    } on Object {
      return null;
    }
  }

  @override
  String toString() => 'Session(user: $userId, session: $sessionId, access until $accessTokenExpiresAt)';
}

/// Where the session survives app restarts.
abstract interface class SessionStore {
  Future<Session?> read();
  Future<void> write(Session session);
  Future<void> clear();
}

/// Android Keystore-backed storage. The whole session is one entry, so a
/// rotation is written atomically: never a new access token with an old
/// refresh token. Each flavor has its own application id, hence its own store.
class SecureSessionStore implements SessionStore {
  SecureSessionStore([FlutterSecureStorage? storage]) : _storage = storage ?? const FlutterSecureStorage();

  static const _key = 'dispatchpay.session.v1';
  final FlutterSecureStorage _storage;

  @override
  Future<Session?> read() async {
    final raw = await _storage.read(key: _key);
    if (raw == null) return null;
    final decoded = jsonDecode(raw);
    return decoded is Map<String, Object?> ? Session.tryFromJson(decoded) : null;
  }

  @override
  Future<void> write(Session session) => _storage.write(key: _key, value: jsonEncode(session.toJson()));

  @override
  Future<void> clear() => _storage.delete(key: _key);
}

/// In-memory store for tests.
class MemorySessionStore implements SessionStore {
  MemorySessionStore([this.session]);

  Session? session;

  @override
  Future<Session?> read() async => session;

  @override
  Future<void> write(Session value) async => session = value;

  @override
  Future<void> clear() async => session = null;
}
