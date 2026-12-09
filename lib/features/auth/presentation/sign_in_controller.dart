import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/session_controller.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/time/clock.dart';
import '../data/email_sign_in.dart';

enum SignInStep { email, code }

class SignInState {
  const SignInState({
    this.step = SignInStep.email,
    this.challenge,
    this.busy = false,
    this.failure,
    this.wrongAttempts = 0,
    this.blockedUntil,
    this.codeResent = false,
  });

  final SignInStep step;
  final OtpChallenge? challenge;
  final bool busy;

  /// The last failure to show, or null.
  final AppFailure? failure;

  /// Wrong codes entered for the current [challenge].
  final int wrongAttempts;

  /// Set after `429`: no sending or verifying until then.
  final DateTime? blockedUntil;

  /// A resend succeeded (the screen confirms it once).
  final bool codeResent;

  bool get attemptsExhausted => wrongAttempts >= OtpChallenge.maxAttempts;
  int get attemptsLeft => OtpChallenge.maxAttempts - wrongAttempts;

  SignInState copyWith({
    SignInStep? step,
    OtpChallenge? challenge,
    bool? busy,
    AppFailure? failure,
    bool clearFailure = false,
    int? wrongAttempts,
    DateTime? blockedUntil,
    bool clearBlock = false,
    bool? codeResent,
  }) => SignInState(
    step: step ?? this.step,
    challenge: challenge ?? this.challenge,
    busy: busy ?? this.busy,
    failure: clearFailure ? null : (failure ?? this.failure),
    wrongAttempts: wrongAttempts ?? this.wrongAttempts,
    blockedUntil: clearBlock ? null : (blockedUntil ?? this.blockedUntil),
    codeResent: codeResent ?? false,
  );
}

/// The sign-in (and sign-up) flow: email → emailed code → session.
///
/// Limits enforced here mirror the backend's: resend only after the cooldown
/// it announced, at most 5 wrong codes per code (then a new code is needed),
/// codes expire, and after `429` nothing is sent until `Retry-After` passes.
class SignInController extends Notifier<SignInState> {
  @override
  SignInState build() => const SignInState();

  Clock get _clock => ref.read(clockProvider);

  bool get _blocked {
    final until = state.blockedUntil;
    return until != null && _clock().isBefore(until);
  }

  /// Step 1: send a code to [input] (as typed).
  Future<void> sendCode(String input) async {
    if (state.busy || _blocked) return;
    final email = EmailAddress.tryParse(input);
    if (email == null) {
      state = state.copyWith(
        failure: const AppFailure(kind: FailureKind.validation, code: ErrorCodes.invalidEmail),
      );
      return;
    }
    await _send(email, resend: false);
  }

  /// Step 2: send another code, once the resend cooldown has passed.
  Future<void> resend() async {
    final challenge = state.challenge;
    if (challenge == null || state.busy || _blocked) return;
    if (_clock().isBefore(challenge.resendAvailableAt)) return;
    await _send(challenge.email, resend: true);
  }

  Future<void> _send(EmailAddress email, {required bool resend}) async {
    state = state.copyWith(busy: true, clearFailure: true, clearBlock: true);
    try {
      final challenge = await ref.read(signInMethodProvider).sendCode(email);
      state = SignInState(step: SignInStep.code, challenge: challenge, codeResent: resend);
    } on Object catch (error) {
      _fail(error);
    }
  }

  /// Step 2: check the typed code.
  Future<void> verify(String code) async {
    final challenge = state.challenge;
    if (challenge == null || state.busy || _blocked || state.attemptsExhausted) return;
    if (!_clock().isBefore(challenge.expiresAt)) {
      state = state.copyWith(
        failure: const AppFailure(kind: FailureKind.validation, code: ErrorCodes.otpExpired),
      );
      return;
    }
    if (!RegExp(r'^\d{6}$').hasMatch(code)) return;

    state = state.copyWith(busy: true, clearFailure: true);
    try {
      final session = await ref.read(signInMethodProvider).verify(challenge, code);
      await ref.read(sessionControllerProvider.notifier).signIn(session);
      state = const SignInState();
    } on Object catch (error) {
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.invalidOtp) {
        state = state.copyWith(busy: false, failure: failure, wrongAttempts: state.wrongAttempts + 1);
      } else {
        _fail(failure);
      }
    }
  }

  /// Back to the email, keeping any rate limit in force.
  void changeEmail() => state = SignInState(blockedUntil: state.blockedUntil);

  void _fail(Object error) {
    final failure = AppFailure.from(error);
    state = state.copyWith(
      busy: false,
      failure: failure,
      blockedUntil: failure.kind == FailureKind.rateLimited
          ? _clock().add(failure.retryAfter ?? const Duration(seconds: 30))
          : null,
    );
  }
}

final signInControllerProvider = NotifierProvider<SignInController, SignInState>(SignInController.new);
