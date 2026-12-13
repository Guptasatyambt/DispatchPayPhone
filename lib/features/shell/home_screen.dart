import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/features/feature_registry.dart';
import '../../core/l10n/l10n.dart';
import '../../core/tenancy/business_access.dart';
import '../master_data/presentation/common.dart';
import '../voice/presentation/voice_screen.dart';

/// Landing screen of a business. The microphone opens voice commands for
/// members who may use them.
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
        if (access != null && access.canSee(AppFeature.voiceCommands))
          Positioned(
            right: 16,
            bottom: 16,
            child: FloatingActionButton(
              tooltip: l10n.homeVoiceTooltip,
              onPressed: () => pushPage<void>(context, const VoiceScreen()),
              child: const Icon(Icons.mic_none),
            ),
          ),
      ],
    );
  }
}
