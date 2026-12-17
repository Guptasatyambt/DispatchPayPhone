import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

import '../errors/app_failure.dart';
import '../errors/failure_messages.dart';
import '../l10n/l10n.dart';

class LoadingView extends StatelessWidget {
  const LoadingView({super.key});

  @override
  Widget build(BuildContext context) => const Center(child: CircularProgressIndicator());
}

class EmptyView extends StatelessWidget {
  const EmptyView({super.key, this.message, this.icon = Icons.inbox_outlined});

  final String? message;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    // Scrollable so a short space (half a hub, large font sizes) never overflows.
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(icon, size: 48, color: theme.colorScheme.outline),
            const SizedBox(height: 12),
            Text(message ?? context.l10n.commonEmpty, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}

/// A failure with its localized message, the support reference, and retry.
class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.error, this.onRetry});

  /// Anything thrown; converted with [AppFailure.from].
  final Object error;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final failure = AppFailure.from(error);
    // Scrollable so a short space (half a hub, large font sizes) never overflows.
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 48, color: theme.colorScheme.error),
            const SizedBox(height: 12),
            Text(failureMessage(l10n, failure), textAlign: TextAlign.center, style: theme.textTheme.bodyLarge),
            if (failure.shortReference != null) ...[const SizedBox(height: 8), FailureReference(failure: failure)],
            if (onRetry != null) ...[
              const SizedBox(height: 16),
              FilledButton.tonal(onPressed: onRetry, child: Text(l10n.commonRetry)),
            ],
          ],
        ),
      ),
    );
  }
}

/// "Reference: 3c8d4c23", long-press to copy the full correlation id.
class FailureReference extends StatelessWidget {
  const FailureReference({super.key, required this.failure});

  final AppFailure failure;

  @override
  Widget build(BuildContext context) => GestureDetector(
    onLongPress: () => Clipboard.setData(ClipboardData(text: failure.correlationId ?? '')),
    child: Text(
      context.l10n.commonReference(failure.shortReference ?? ''),
      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.outline),
    ),
  );
}

/// Shows a failure as a snackbar, for actions that keep the user on the screen.
void showFailureSnackBar(BuildContext context, Object error) {
  final failure = AppFailure.from(error);
  final reference = failure.shortReference;
  final message = failureMessage(context.l10n, failure);
  ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(
      SnackBar(content: Text(reference == null ? message : '$message\n${context.l10n.commonReference(reference)}')),
    );
}
