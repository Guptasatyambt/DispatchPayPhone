import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/errors/app_failure.dart';
import '../../core/features/feature_registry.dart';
import '../../core/l10n/l10n.dart';
import '../../core/tenancy/business_access.dart';
import '../../core/tenancy/selected_business.dart';
import '../../core/ui/async_views.dart';
import '../../core/ui/future_update.dart';

/// Scaffold with the navigation menu around every screen of a business.
///
/// The back button returns to Home from any other screen of the menu.
///
/// Loads the member's access first. If the membership was suspended or is
/// gone, it forgets the business and the router returns to the list.
class AppShell extends ConsumerWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final current = _featureAt(location);

    ref.listen(businessAccessProvider, (_, next) {
      if (next case AsyncError(:final error) when AppFailure.from(error).code == ErrorCodes.profileIncomplete) {
        // The mobile was removed elsewhere; reloading the profile sends the user to add it.
        ref.invalidate(meProvider);
        return;
      }
      if (next case AsyncError(:final error) when isLostMembership(error)) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.businessLost)));
        ref.read(selectedBusinessProvider.notifier).clear();
      }
    });

    final access = ref.watch(businessAccessProvider);
    // Back on any screen of the menu goes to Home; only Home leaves the app.
    // Pages opened inside a screen still go back one page first.
    return PopScope(
      canPop: location == '/home',
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) context.go('/home');
      },
      child: Scaffold(
        appBar: AppBar(title: Text(current?.label(l10n) ?? l10n.appTitle)),
        drawer: access.value == null ? null : AppDrawer(access: access.value!, current: current),
        body: switch (access) {
          AsyncData(value: final _?) => child,
          AsyncError(:final error) when !isLostMembership(error) => ErrorView(
            error: error,
            onRetry: () => ref
              ..invalidate(meProvider)
              ..invalidate(businessAccessProvider),
          ),
          _ => const LoadingView(),
        },
      ),
    );
  }

  static AppFeature? _featureAt(String location) {
    if (location == '/home') return AppFeature.home;
    if (location == '/settings') return AppFeature.settings;
    final segments = Uri.parse(location).pathSegments;
    return segments.length >= 2 && segments.first == 'f' ? AppFeature.byName(segments[1]) : null;
  }
}

/// The features this member may use, grouped by section. Features whose
/// backend is not built yet carry the future-update badge and still open (to
/// explain they are coming).
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.access, this.current});

  final BusinessAccess access;
  final AppFeature? current;

  static String routeOf(AppFeature feature) => switch (feature) {
    AppFeature.home => '/home',
    AppFeature.settings => '/settings',
    _ => feature.path,
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final children = <Widget>[
      DrawerHeader(
        margin: EdgeInsets.zero,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.end,
          children: [
            Text(
              access.businessName,
              style: theme.textTheme.headlineSmall,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            Text(access.isOwner ? l10n.businessRoleOwner : l10n.businessRoleWorker, style: theme.textTheme.bodyMedium),
            const SizedBox(height: 4),
            TextButton.icon(
              style: TextButton.styleFrom(padding: EdgeInsets.zero, visualDensity: VisualDensity.compact),
              icon: const Icon(Icons.swap_horiz, size: 18),
              label: Text(l10n.businessSwitch),
              onPressed: () {
                Navigator.of(context).pop();
                context.go('/businesses');
              },
            ),
          ],
        ),
      ),
    ];
    for (final section in NavSection.values) {
      final features = AppFeature.values.where((f) => f.section == section && access.canSee(f)).toList();
      if (features.isEmpty) continue;
      children.add(
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 16, 16, 4),
          child: Text(
            section.label(l10n),
            style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary),
          ),
        ),
      );
      for (final feature in features) {
        children.add(
          ListTile(
            leading: Icon(feature.icon),
            title: Text(feature.label(l10n)),
            trailing: feature.available ? null : const FutureUpdateBadge(),
            selected: feature == current,
            onTap: () {
              Navigator.of(context).pop();
              context.go(routeOf(feature));
            },
          ),
        );
      }
    }
    return Drawer(
      child: ListView(padding: EdgeInsets.zero, children: children),
    );
  }
}

/// A feature's screen, if the member may use it. A link or a stale menu can
/// still lead here without access; the backend would refuse anyway.
class FeatureScreen extends ConsumerWidget {
  const FeatureScreen({super.key, required this.feature, this.screen});

  final AppFeature feature;
  final WidgetBuilder? screen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(businessAccessProvider).value;
    if (access == null) return const LoadingView();
    if (!access.canSee(feature)) {
      return EmptyView(message: context.l10n.errorAccessDenied, icon: Icons.lock_outline);
    }
    if (!feature.available) return FutureUpdateScreen(feature: feature, showAppBar: false);
    return screen?.call(context) ?? PendingFeatureScreen(feature: feature);
  }
}

/// Placeholder for an available feature whose screen comes in a later
/// milestone of this release.
class PendingFeatureScreen extends StatelessWidget {
  const PendingFeatureScreen({super.key, required this.feature});

  final AppFeature feature;

  @override
  Widget build(BuildContext context) => Center(
    child: Padding(
      padding: const EdgeInsets.all(32),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(feature.icon, size: 64, color: Theme.of(context).colorScheme.outline),
          const SizedBox(height: 16),
          Text(context.l10n.pendingScreenMessage, textAlign: TextAlign.center),
        ],
      ),
    ),
  );
}
