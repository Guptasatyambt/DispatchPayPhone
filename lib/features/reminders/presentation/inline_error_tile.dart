import 'package:flutter/material.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';

/// A failed load inside a longer page: one line with a retry button, not a
/// full-page error.
class InlineErrorTile extends StatelessWidget {
  const InlineErrorTile({super.key, required this.error, required this.onRetry});

  final Object error;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return ListTile(
      dense: true,
      leading: Icon(Icons.error_outline, size: 20, color: Theme.of(context).colorScheme.error),
      title: Text(failureMessage(l10n, AppFailure.from(error))),
      trailing: IconButton(tooltip: l10n.commonRetry, icon: const Icon(Icons.refresh), onPressed: onRetry),
    );
  }
}
