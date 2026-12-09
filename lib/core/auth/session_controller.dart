import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../time/clock.dart';
import 'session.dart';

enum SessionStatus { restoring, signedOut, signedIn }

/// Why the app returned to sign-in; the sign-in screen explains it.
enum SignOutReason { userRequested, sessionExpired }

class SessionState {
  const SessionState._(this.status, this.session, this.signOutReason);

  const SessionState.restoring() : this._(SessionStatus.restoring, null, null);
  const SessionState.signedOut([SignOutReason? reason]) : this._(SessionStatus.signedOut, null, reason);
  const SessionState.signedIn(Session session) : this._(SessionStatus.signedIn, session, null);

  final SessionStatus status;
  final Session? session;
  final SignOutReason? signOutReason;
}

final sessionStoreProvider = Provider<SessionStore>((ref) => SecureSessionStore());

/// Called after the session ends (sign-out or expiry), before the UI moves
/// to sign-in: wipes tenant data such as the local database and the selected
/// business. Registered by those owners.
typedef SessionEndHook = Future<void> Function();

final sessionEndHooksProvider = Provider<List<SessionEndHook>>((ref) => []);

/// The single source of truth for "who is signed in on this device".
///
/// The network layer reads [current] for every request and calls
/// [replaceTokens] after a refresh and [expire] when the backend no longer
/// accepts the session.
class SessionController extends Notifier<SessionState> {
  @override
  SessionState build() {
    unawaited(Future.microtask(_restore));
    return const SessionState.restoring();
  }

  SessionStore get _store => ref.read(sessionStoreProvider);

  Session? get current => state.session;

  Future<void> _restore() async {
    Session? saved;
    try {
      saved = await _store.read();
    } on Object {
      // Unreadable keystore entry (e.g. after a restore to another device): start clean.
      await _store.clear();
    }
    if (saved == null || saved.refreshTokenExpired(ref.read(clockProvider)())) {
      if (saved != null) await _store.clear();
      state = const SessionState.signedOut();
    } else {
      state = SessionState.signedIn(saved);
    }
  }

  /// After OTP verification (Milestone 2).
  Future<void> signIn(Session session) async {
    await _store.write(session);
    state = SessionState.signedIn(session);
  }

  /// Persists rotated tokens. Ignored if the session changed meanwhile, so a
  /// late refresh can never resurrect a signed-out or different session.
  Future<void> replaceTokens(Session rotated) async {
    final active = current;
    if (active == null || active.sessionId != rotated.sessionId) return;
    await _store.write(rotated);
    state = SessionState.signedIn(rotated);
  }

  /// The backend refused the session (refresh failed with 401, revoked, etc.).
  Future<void> expire() => _end(SignOutReason.sessionExpired);

  /// Local part of signing out. Milestone 2 calls the revoke endpoint first.
  Future<void> signOut() => _end(SignOutReason.userRequested);

  Future<void> _end(SignOutReason reason) async {
    if (state.status == SessionStatus.signedOut) return;
    await _store.clear();
    for (final hook in ref.read(sessionEndHooksProvider)) {
      await hook();
    }
    state = SessionState.signedOut(reason);
  }
}

final sessionControllerProvider = NotifierProvider<SessionController, SessionState>(SessionController.new);
