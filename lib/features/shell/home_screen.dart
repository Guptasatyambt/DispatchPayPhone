import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/l10n/l10n.dart';
import '../../core/tenancy/business_access.dart';
import '../../core/ui/async_views.dart';
import 'section_hub_screen.dart';

/// Landing screen of a business: the hub of the first bottom tab the member
/// may use (Payments for the owner). A worker without any tab is welcomed and
/// pointed to the menu, or told they are waiting for access.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(businessAccessProvider).value;
    if (access == null) return const LoadingView();
    final tabs = access.bottomTabs;
    if (tabs.isNotEmpty) return SectionHubScreen(section: tabs.first);

    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Center(
      child: SingleChildScrollView(
        padding: const EdgeInsets.all(32),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.homeWelcome, style: theme.textTheme.titleLarge, textAlign: TextAlign.center),
            const SizedBox(height: 8),
            Text(access.businessName, style: theme.textTheme.titleMedium, textAlign: TextAlign.center),
            const SizedBox(height: 24),
            if (access.awaitingAccess)
              Card(
                child: ListTile(
                  leading: const Icon(Icons.hourglass_empty),
                  title: Text(l10n.businessAwaitingAccess(access.businessName)),
                ),
              )
            else
              Text(l10n.homeNoTabs, textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
