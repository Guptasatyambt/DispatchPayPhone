import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../core/features/feature_registry.dart';
import '../../core/l10n/l10n.dart';
import '../../core/tenancy/business_access.dart';
import '../../core/ui/async_views.dart';

/// A section's tab page (Payments, Sales), if the member may use the
/// section. A link or a stale tab can still lead here without access.
class TabPage extends ConsumerWidget {
  const TabPage({super.key, required this.section, required this.child});

  final NavSection section;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(businessAccessProvider).value;
    if (access == null) return const LoadingView();
    if (!access.canUse(section)) {
      return EmptyView(message: context.l10n.errorAccessDenied, icon: Icons.lock_outline);
    }
    return child;
  }
}
