import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/features/feature_registry.dart';
import '../../core/l10n/l10n.dart';
import '../../core/tenancy/business_access.dart';
import '../../core/ui/future_update.dart';

/// Landing screen of a business. The microphone is the entry point for voice
/// commands (F09–F12), which are a future update.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final access = ref.watch(businessAccessProvider).value;
    return Stack(
      children: [
        Center(
          child: Padding(
            padding: const EdgeInsets.all(32),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text(l10n.homeWelcome, style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
                if (access != null) ...[
                  const SizedBox(height: 8),
                  Text(access.businessName, style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
                ],
                if (access != null && access.awaitingAccess) ...[
                  const SizedBox(height: 24),
                  Card(
                    child: ListTile(
                      leading: const Icon(Icons.hourglass_empty),
                      title: Text(l10n.businessAwaitingAccess(access.businessName)),
                    ),
                  ),
                ],
              ],
            ),
          ),
        ),
        Positioned(
          right: 16,
          bottom: 16,
          child: FloatingActionButton(
            tooltip: l10n.homeVoiceTooltip,
            onPressed: () => showFutureUpdateSheet(context, AppFeature.voiceCommands),
            child: const Icon(Icons.mic_none),
          ),
        ),
      ],
    );
  }
}
