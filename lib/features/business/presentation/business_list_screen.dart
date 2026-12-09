import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/generated/models/membership_summary.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/async_views.dart';
import '../../auth/data/auth_providers.dart';
import '../../auth/presentation/sign_out.dart';

/// The businesses the user belongs to. Picking one opens it; suspended
/// memberships are listed but cannot be opened.
class BusinessListScreen extends ConsumerWidget {
  const BusinessListScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final me = ref.watch(meProvider);
    final selected = ref.watch(selectedBusinessProvider);

    // Opened to switch business: back returns to the one still selected.
    return PopScope(
      canPop: selected == null,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go('/home');
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.businessListTitle),
          automaticallyImplyLeading: false,
          leading: selected == null
              ? null
              : IconButton(
                  icon: const Icon(Icons.close),
                  tooltip: l10n.commonClose,
                  onPressed: () => context.go('/home'),
                ),
          actions: [
            PopupMenuButton<SignOutScope>(
              onSelected: (scope) => confirmAndSignOut(context, ref, scope),
              itemBuilder: (_) => [
                PopupMenuItem(value: SignOutScope.thisDevice, child: Text(l10n.settingsSignOut)),
                PopupMenuItem(value: SignOutScope.allDevices, child: Text(l10n.settingsSignOutAll)),
              ],
            ),
          ],
        ),
        body: switch (me) {
          AsyncData(:final value) => _Memberships(memberships: value.memberships ?? const [], selected: selected),
          AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(meProvider)),
          _ => const LoadingView(),
        },
        bottomNavigationBar: SafeArea(
          child: Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            child: Row(
              children: [
                Expanded(
                  child: OutlinedButton.icon(
                    icon: const Icon(Icons.link),
                    label: Text(l10n.businessJoin),
                    onPressed: () => context.push('/join'),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: FilledButton.icon(
                    icon: const Icon(Icons.add_business_outlined),
                    label: Text(l10n.businessCreate),
                    onPressed: () => context.push('/businesses/new'),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _Memberships extends ConsumerWidget {
  const _Memberships({required this.memberships, required this.selected});

  final List<MembershipSummary> memberships;
  final String? selected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    if (memberships.isEmpty) {
      return EmptyView(message: l10n.businessListEmpty, icon: Icons.storefront_outlined);
    }
    return RefreshIndicator(
      onRefresh: () => ref.refresh(meProvider.future),
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(vertical: 8),
        itemCount: memberships.length,
        separatorBuilder: (_, _) => const Divider(height: 1),
        itemBuilder: (context, index) {
          final membership = memberships[index];
          final role = membership.isOwner ? l10n.businessRoleOwner : l10n.businessRoleWorker;
          return ListTile(
            enabled: membership.isActive,
            leading: Icon(membership.isOwner ? Icons.storefront : Icons.badge_outlined),
            title: Text(membership.businessName ?? ''),
            subtitle: Text(membership.isActive ? role : '$role · ${l10n.businessSuspended}'),
            trailing: membership.businessId == selected ? const Icon(Icons.check) : null,
            onTap: () async {
              await ref.read(selectedBusinessProvider.notifier).select(membership.businessId!);
              if (context.mounted) context.go('/home');
            },
          );
        },
      ),
    );
  }
}
