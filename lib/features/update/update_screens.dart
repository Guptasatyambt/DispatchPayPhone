import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/l10n.dart';
import '../../core/update/app_update.dart';

const updateRequiredPath = '/update-required';

/// Shown instead of every other screen when this build is no longer
/// supported. It cannot be dismissed or left with the back button.
class UpdateRequiredScreen extends ConsumerWidget {
  const UpdateRequiredScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return PopScope(
      canPop: false,
      child: Scaffold(
        body: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Icon(Icons.system_update, size: 72, color: theme.colorScheme.primary),
                const SizedBox(height: 24),
                Text(
                  l10n.updateRequiredTitle,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.w600),
                ),
                const SizedBox(height: 12),
                Text(l10n.updateRequiredBody, textAlign: TextAlign.center, style: theme.textTheme.bodyLarge),
                const SizedBox(height: 8),
                Text(
                  l10n.updateRequiredSafe,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                ),
                const SizedBox(height: 32),
                FilledButton.icon(
                  key: const Key('update-now'),
                  onPressed: () => _startUpdate(ref),
                  icon: const Icon(Icons.download),
                  label: Text(l10n.updateNow),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

void _startUpdate(WidgetRef ref) =>
    unawaited(ref.read(updateLauncherProvider)(ref.read(appUpdateProvider), ref.read(appBuildProvider)));

/// "Update available" card for Home, when a newer build exists but this one
/// still works. "Later" hides it until the next newer build.
class UpdateAvailableBanner extends ConsumerWidget {
  const UpdateAvailableBanner({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (!ref.watch(appUpdateProvider.select((s) => s.showOptionalBanner))) return const SizedBox.shrink();
    final l10n = context.l10n;
    return Card(
      margin: const EdgeInsets.only(top: 16),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(16, 12, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Icon(Icons.system_update),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(l10n.updateAvailableTitle, style: Theme.of(context).textTheme.titleSmall),
                      Text(l10n.updateAvailableBody),
                    ],
                  ),
                ),
              ],
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                TextButton(
                  onPressed: () => unawaited(ref.read(appUpdateProvider.notifier).dismissOptional()),
                  child: Text(l10n.updateLater),
                ),
                TextButton(onPressed: () => _startUpdate(ref), child: Text(l10n.updateNow)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
