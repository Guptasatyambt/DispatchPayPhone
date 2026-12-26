import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/auth/session_controller.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/design.dart';
import '../data/email_sign_in.dart';
import 'sign_in_controller.dart';

/// `0:27`, `1:05`.
String formatCountdown(Duration remaining) {
  final seconds = remaining.inSeconds.clamp(0, 359999);
  return '${seconds ~/ 60}:${(seconds % 60).toString().padLeft(2, '0')}';
}

/// Rebuilds every second while [until] is in the future.
class Countdown extends ConsumerStatefulWidget {
  const Countdown({super.key, required this.until, required this.builder});

  final DateTime? until;
  final Widget Function(BuildContext context, Duration? remaining) builder;

  @override
  ConsumerState<Countdown> createState() => _CountdownState();
}

class _CountdownState extends ConsumerState<Countdown> {
  Timer? _timer;

  Duration? _remaining() {
    final until = widget.until;
    if (until == null) return null;
    final left = until.difference(ref.read(clockProvider)());
    return left > Duration.zero ? left : null;
  }

  void _sync() {
    _timer?.cancel();
    if (_remaining() != null) {
      _timer = Timer.periodic(const Duration(seconds: 1), (_) {
        if (!mounted) return;
        setState(() {});
        if (_remaining() == null) _timer?.cancel();
      });
    }
  }

  @override
  void initState() {
    super.initState();
    _sync();
  }

  @override
  void didUpdateWidget(Countdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.until != widget.until) _sync();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.builder(context, _remaining());
}

class SignInScreen extends ConsumerWidget {
  const SignInScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final state = ref.watch(signInControllerProvider);
    final expired = ref.watch(sessionControllerProvider).signOutReason == SignOutReason.sessionExpired;

    ref.listen(signInControllerProvider, (previous, next) {
      if (next.codeResent && !(previous?.codeResent ?? false)) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.signInCodeResent)));
      }
    });

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.signInTitle),
        leading: state.step == SignInStep.code
            ? BackButton(onPressed: () => ref.read(signInControllerProvider.notifier).changeEmail())
            : null,
        actions: const [_LanguageButton()],
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Padding(
                padding: const EdgeInsets.only(top: 8, bottom: 28),
                child: Center(child: BrandWordmark(name: l10n.appTitle, height: 44)),
              ),
              AnimatedSwitcher(
                duration: const Duration(milliseconds: 200),
                child: state.step == SignInStep.email
                    ? _EmailStep(key: const ValueKey('email'), state: state, sessionExpired: expired)
                    : _CodeStep(key: const ValueKey('code'), state: state),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _LanguageButton extends ConsumerWidget {
  const _LanguageButton();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return PopupMenuButton<AppLanguage>(
      icon: const Icon(Icons.translate),
      tooltip: l10n.signInLanguageTooltip,
      onSelected: (language) => ref.read(languageProvider.notifier).select(language),
      itemBuilder: (_) => [
        PopupMenuItem(value: AppLanguage.english, child: Text(l10n.languageEnglish)),
        PopupMenuItem(value: AppLanguage.hindi, child: Text(l10n.languageHindi)),
      ],
    );
  }
}

/// The message for a failure on this screen; `null` when there is none.
String? _failureText(AppLocalizations l10n, SignInState state, {required Duration? blockedFor}) {
  if (blockedFor != null) return l10n.signInBlockedFor(formatCountdown(blockedFor));
  final failure = state.failure;
  if (failure == null || failure.kind == FailureKind.rateLimited) return null;
  if (failure.code == ErrorCodes.invalidOtp) {
    return state.attemptsExhausted ? l10n.signInAttemptsExhausted : l10n.signInAttemptsLeft(state.attemptsLeft);
  }
  return failureMessage(l10n, failure);
}

class _EmailStep extends ConsumerStatefulWidget {
  const _EmailStep({super.key, required this.state, required this.sessionExpired});

  final SignInState state;
  final bool sessionExpired;

  @override
  ConsumerState<_EmailStep> createState() => _EmailStepState();
}

class _EmailStepState extends ConsumerState<_EmailStep> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _controller.text = widget.state.challenge?.email.value ?? '';
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _submit() => ref.read(signInControllerProvider.notifier).sendCode(_controller.text);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final state = widget.state;
    return Countdown(
      until: state.blockedUntil,
      builder: (context, blockedFor) {
        final error = _failureText(l10n, state, blockedFor: blockedFor);
        final canSend = !state.busy && blockedFor == null;
        return SurfacePanel(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (widget.sessionExpired) ...[
                DecoratedBox(
                  decoration: BoxDecoration(
                    color: BrandAccent.blue.wash(context),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(12),
                    child: Row(
                      children: [
                        Icon(Icons.info_outline, color: BrandAccent.blue.of(context)),
                        const SizedBox(width: 10),
                        Expanded(child: Text(l10n.errorSessionExpired)),
                      ],
                    ),
                  ),
                ),
                const SizedBox(height: 16),
              ],
              Text(l10n.signInEmailTitle, style: _titleStyle(context)),
              const SizedBox(height: 8),
              Text(l10n.signInEmailHelp, style: theme.textTheme.bodyMedium),
              const SizedBox(height: 24),
              TextField(
                controller: _controller,
                autofocus: true,
                keyboardType: TextInputType.emailAddress,
                textInputAction: TextInputAction.send,
                autocorrect: false,
                enableSuggestions: false,
                autofillHints: const [AutofillHints.email],
                inputFormatters: [
                  FilteringTextInputFormatter.deny(RegExp(r'\s')),
                  LengthLimitingTextInputFormatter(EmailAddress.maxLength),
                ],
                decoration: InputDecoration(labelText: l10n.signInEmailLabel, errorText: error, errorMaxLines: 3),
                onSubmitted: canSend ? (_) => _submit() : null,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: canSend ? _submit : null,
                child: state.busy ? const _ButtonProgress() : Text(l10n.signInSendCode),
              ),
              if (state.failure?.correlationId != null && blockedFor == null) ...[
                const SizedBox(height: 12),
                Center(child: FailureReference(failure: state.failure!)),
              ],
            ],
          ),
        );
      },
    );
  }
}

class _CodeStep extends ConsumerStatefulWidget {
  const _CodeStep({super.key, required this.state});

  final SignInState state;

  @override
  ConsumerState<_CodeStep> createState() => _CodeStepState();
}

class _CodeStepState extends ConsumerState<_CodeStep> {
  final _controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _fillDevCode();
  }

  @override
  void didUpdateWidget(_CodeStep oldWidget) {
    super.didUpdateWidget(oldWidget);
    // A new code, or a wrong one: clear the field for the next try.
    final newChallenge = oldWidget.state.challenge != widget.state.challenge;
    final wrongCode = widget.state.wrongAttempts > oldWidget.state.wrongAttempts;
    if (newChallenge || wrongCode) _controller.clear();
    if (newChallenge) _fillDevCode();
  }

  /// DEVELOPMENT ONLY (see [devOtpAutofill]): the backend sent the code back,
  /// so fill it in and sign in as if it had been typed.
  void _fillDevCode() {
    final code = widget.state.challenge?.devCode;
    if (code == null) return;
    _controller.text = code;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (mounted) _verify();
    });
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _verify() => ref.read(signInControllerProvider.notifier).verify(_controller.text);

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final state = widget.state;
    final challenge = state.challenge!;
    final notifier = ref.read(signInControllerProvider.notifier);

    return Countdown(
      until: state.blockedUntil,
      builder: (context, blockedFor) {
        final expired = !ref.read(clockProvider)().isBefore(challenge.expiresAt);
        final error = expired && state.failure == null
            ? l10n.signInCodeExpired
            : _failureText(l10n, state, blockedFor: blockedFor);
        final canVerify = !state.busy && blockedFor == null && !state.attemptsExhausted && !expired;

        return SurfacePanel(
          padding: const EdgeInsets.fromLTRB(18, 20, 18, 18),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(l10n.signInCodeTitle, style: _titleStyle(context)),
              const SizedBox(height: 8),
              Text(l10n.signInCodeSentTo(challenge.email.value), style: theme.textTheme.bodyMedium),
              Align(
                alignment: AlignmentDirectional.centerStart,
                child: TextButton(onPressed: notifier.changeEmail, child: Text(l10n.signInChangeEmail)),
              ),
              const SizedBox(height: 8),
              TextField(
                controller: _controller,
                autofocus: true,
                enabled: canVerify,
                keyboardType: TextInputType.number,
                textInputAction: TextInputAction.done,
                autofillHints: const [AutofillHints.oneTimeCode],
                inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(6)],
                style: theme.textTheme.headlineSmall?.copyWith(letterSpacing: 8),
                decoration: InputDecoration(labelText: l10n.signInCodeLabel, errorText: error, errorMaxLines: 3),
                // A complete code (typed or pasted from the email) is sent at once.
                onChanged: (value) {
                  if (value.length == 6 && canVerify) _verify();
                },
                onSubmitted: canVerify ? (_) => _verify() : null,
              ),
              const SizedBox(height: 24),
              FilledButton(
                onPressed: canVerify && _controller.text.length == 6 ? _verify : null,
                child: state.busy ? const _ButtonProgress() : Text(l10n.signInVerify),
              ),
              const SizedBox(height: 8),
              Countdown(
                until: challenge.resendAvailableAt,
                builder: (context, resendIn) => resendIn != null
                    ? Padding(
                        padding: const EdgeInsets.symmetric(vertical: 12),
                        child: Text(
                          l10n.signInResendIn(formatCountdown(resendIn)),
                          textAlign: TextAlign.center,
                          style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.outline),
                        ),
                      )
                    : TextButton(
                        onPressed: state.busy || blockedFor != null ? null : notifier.resend,
                        child: Text(l10n.signInResend),
                      ),
              ),
              if (state.failure?.correlationId != null && state.failure?.code != ErrorCodes.invalidOtp) ...[
                const SizedBox(height: 12),
                Center(child: FailureReference(failure: state.failure!)),
              ],
            ],
          ),
        );
      },
    );
  }
}

/// A step's heading, in the navy of the page titles.
TextStyle? _titleStyle(BuildContext context) => Theme.of(
  context,
).textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w700, color: BrandAccent.navy.of(context));

class _ButtonProgress extends StatelessWidget {
  const _ButtonProgress();

  @override
  Widget build(BuildContext context) =>
      const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2));
}

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) => Scaffold(
    // The same logo, size and place as the native splash before it, so the
    // hand-over does not jump; the spinner shows the session is loading.
    body: Stack(
      children: [
        Center(child: BrandWordmark(name: context.l10n.appTitle, height: 54)),
        const Align(
          alignment: Alignment(0, 0.5),
          child: SizedBox.square(dimension: 28, child: CircularProgressIndicator(strokeWidth: 3)),
        ),
      ],
    ),
  );
}
