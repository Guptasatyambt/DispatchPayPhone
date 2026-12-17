import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/errors/app_failure.dart';
import '../../core/features/feature_registry.dart';
import '../../core/l10n/l10n.dart';
import '../../core/sync/sync_controller.dart';
import '../../core/tenancy/business_access.dart';
import '../../core/tenancy/selected_business.dart';
import '../../core/ui/async_views.dart';
import '../../core/ui/future_update.dart';
import '../auth/data/auth_providers.dart';
import '../auth/presentation/sign_out.dart';
import '../master_data/presentation/common.dart';
import '../notifications/presentation/notifications_screen.dart';
import '../sync/presentation/sync_screen.dart';
import '../voice/presentation/voice_screen.dart';

/// Scaffold around every screen of a business: the bottom tabs (Payments,
/// Invoices, Sales, Insights), the side menu (master data, inventory, team),
/// the account menu at the top right and the voice microphone docked in the
/// bottom bar.
///
/// Back on a screen opened from a tab returns to that tab's hub; back on any
/// other screen returns to Home, and only Home leaves the app.
///
/// Loads the member's access first. If the membership was suspended or is
/// gone, it forgets the business and the router returns to the list.
class AppShell extends ConsumerStatefulWidget {
  const AppShell({super.key, required this.location, required this.child});

  final String location;
  final Widget child;

  @override
  ConsumerState<AppShell> createState() => _AppShellState();
}

class _AppShellState extends ConsumerState<AppShell> {
  final _scaffoldKey = GlobalKey<ScaffoldState>();

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final location = widget.location;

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

    final accessValue = ref.watch(businessAccessProvider);
    final access = accessValue.value;
    final place = ShellPlace.of(location, access);
    final tabs = access?.bottomTabs ?? const <NavSection>[];
    final voice = access != null && access.canSee(AppFeature.voiceCommands);
    final back = place.backTarget(access);

    return PopScope(
      canPop: location == '/home',
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) return;
        // This scope stops the drawer from closing itself on back.
        final scaffold = _scaffoldKey.currentState;
        if (scaffold != null && scaffold.isDrawerOpen) {
          scaffold.closeDrawer();
          return;
        }
        context.go(back);
      },
      child: Scaffold(
        key: _scaffoldKey,
        appBar: AppBar(
          leading: place.isTabScreen ? BackButton(onPressed: () => context.go(back)) : null,
          title: Text(
            place.feature?.label(l10n) ?? access?.businessName ?? l10n.appTitle,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
          ),
          actions: [
            if (access != null) ...[const NotificationsBell(), const AccountButton()],
          ],
        ),
        drawer: access == null ? null : AppDrawer(access: access, current: place.feature),
        body: switch (accessValue) {
          AsyncData(value: final _?) => SyncHeartbeat(
            child: Column(
              children: [
                SyncBanner(onOpen: () => context.go(AppFeature.offlineSync.path)),
                Expanded(child: widget.child),
              ],
            ),
          ),
          AsyncError(:final error) when !isLostMembership(error) => ErrorView(
            error: error,
            onRetry: () => ref
              ..invalidate(meProvider)
              ..invalidate(businessAccessProvider),
          ),
          _ => const LoadingView(),
        },
        floatingActionButton: voice
            ? FloatingActionButton(
                // Screens keep their own buttons (New order, …), which use the default tag.
                heroTag: 'shell-voice',
                tooltip: l10n.homeVoiceTooltip,
                shape: const CircleBorder(),
                onPressed: () => pushPage<void>(context, const VoiceScreen()),
                child: const Icon(Icons.mic_none),
              )
            : null,
        floatingActionButtonLocation: tabs.isEmpty
            ? FloatingActionButtonLocation.centerFloat
            : FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: tabs.isEmpty
            ? null
            : AppBottomTabs(
                tabs: tabs,
                selected: place.section,
                notched: voice,
                onSelected: (section) => context.go(access!.hubPathOf(section)),
              ),
      ),
    );
  }
}

/// Where in the shell a location is: which feature screen (if any) and which
/// bottom tab it belongs to.
class ShellPlace {
  const ShellPlace({this.feature, this.section, this.isHub = false});

  /// The feature screen shown; null on a hub.
  final AppFeature? feature;

  /// The bottom tab the location belongs to; null for side-menu and account screens.
  final NavSection? section;

  final bool isHub;

  /// A feature screen opened from a bottom tab.
  bool get isTabScreen => !isHub && section != null;

  static ShellPlace of(String location, BusinessAccess? access) {
    if (location == '/home') {
      final tabs = access?.bottomTabs ?? const <NavSection>[];
      return ShellPlace(section: tabs.firstOrNull, isHub: true);
    }
    if (location == '/settings') return const ShellPlace(feature: AppFeature.settings);
    final segments = Uri.parse(location).pathSegments;
    if (segments.length >= 2 && segments.first == 's') {
      return ShellPlace(section: NavSection.byName(segments[1]), isHub: true);
    }
    final feature = segments.length >= 2 && segments.first == 'f' ? AppFeature.byName(segments[1]) : null;
    final section = feature?.section;
    return ShellPlace(feature: feature, section: section?.placement == NavPlacement.bottom ? section : null);
  }

  /// Where back leads: the tab's hub from a screen of that tab, otherwise Home.
  String backTarget(BusinessAccess? access) {
    final section = this.section;
    if (isTabScreen && section != null && access != null) return access.hubPathOf(section);
    return '/home';
  }
}

/// The bottom navigation bar. With the microphone, the bar leaves a notch in
/// the middle for it.
class AppBottomTabs extends StatelessWidget {
  const AppBottomTabs({
    super.key,
    required this.tabs,
    required this.selected,
    required this.notched,
    required this.onSelected,
  });

  final List<NavSection> tabs;
  final NavSection? selected;
  final bool notched;
  final ValueChanged<NavSection> onSelected;

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      for (final section in tabs)
        Expanded(
          child: _TabButton(section: section, selected: section == selected, onTap: () => onSelected(section)),
        ),
    ];
    if (notched) items.insert(tabs.length ~/ 2, const SizedBox(width: 72));
    return BottomAppBar(
      shape: notched ? const CircularNotchedRectangle() : null,
      notchMargin: 6,
      height: 68,
      padding: EdgeInsets.zero,
      child: Row(children: items),
    );
  }
}

class _TabButton extends StatelessWidget {
  const _TabButton({required this.section, required this.selected, required this.onTap});

  final NavSection section;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final color = selected ? scheme.onSecondaryContainer : scheme.onSurfaceVariant;
    return Semantics(
      selected: selected,
      button: true,
      child: InkResponse(
        onTap: onTap,
        containedInkWell: true,
        highlightShape: BoxShape.rectangle,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              decoration: BoxDecoration(
                color: selected ? scheme.secondaryContainer : Colors.transparent,
                borderRadius: BorderRadius.circular(16),
              ),
              child: Icon(selected ? section.selectedIcon : section.icon, color: color),
            ),
            const SizedBox(height: 4),
            Text(
              section.label(context.l10n),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(color: color, fontWeight: selected ? FontWeight.w600 : null),
            ),
          ],
        ),
      ),
    );
  }
}

enum _AccountAction { settings, offlineSync, switchBusiness, signOut }

/// The account menu at the top right: settings, offline sync, switching
/// business and signing out.
class AccountButton extends ConsumerWidget {
  const AccountButton({super.key});

  Future<void> _open(BuildContext context, WidgetRef ref) async {
    final action = await showModalBottomSheet<_AccountAction>(
      context: context,
      showDragHandle: true,
      builder: (_) => const _AccountSheet(),
    );
    if (action == null || !context.mounted) return;
    switch (action) {
      case _AccountAction.settings:
        context.go('/settings');
      case _AccountAction.offlineSync:
        context.go(AppFeature.offlineSync.path);
      case _AccountAction.switchBusiness:
        context.go('/businesses');
      case _AccountAction.signOut:
        await confirmAndSignOut(context, ref, SignOutScope.thisDevice);
    }
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final email = ref.watch(meProvider).value?.email ?? '';
    final scheme = Theme.of(context).colorScheme;
    return IconButton(
      tooltip: context.l10n.accountTooltip,
      onPressed: () => _open(context, ref),
      icon: CircleAvatar(
        radius: 16,
        backgroundColor: scheme.primary,
        foregroundColor: scheme.onPrimary,
        child: email.isEmpty ? const Icon(Icons.person_outline, size: 18) : Text(email[0].toUpperCase()),
      ),
    );
  }
}

class _AccountSheet extends ConsumerWidget {
  const _AccountSheet();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final access = ref.watch(businessAccessProvider).value;
    final email = ref.watch(meProvider).value?.email;
    void pick(_AccountAction action) => Navigator.of(context).pop(action);
    return SafeArea(
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.account_circle_outlined),
              title: Text(email ?? l10n.navSectionAccount),
              subtitle: access == null
                  ? null
                  : Text(
                      '${access.businessName} · ${access.isOwner ? l10n.businessRoleOwner : l10n.businessRoleWorker}',
                    ),
            ),
            const Divider(),
            ListTile(
              leading: Icon(AppFeature.settings.icon),
              title: Text(AppFeature.settings.label(l10n)),
              onTap: () => pick(_AccountAction.settings),
            ),
            ListTile(
              leading: Icon(AppFeature.offlineSync.icon),
              title: Text(AppFeature.offlineSync.label(l10n)),
              onTap: () => pick(_AccountAction.offlineSync),
            ),
            ListTile(
              leading: const Icon(Icons.swap_horiz),
              title: Text(l10n.businessSwitch),
              onTap: () => pick(_AccountAction.switchBusiness),
            ),
            ListTile(
              leading: const Icon(Icons.logout),
              title: Text(l10n.settingsSignOut),
              onTap: () => pick(_AccountAction.signOut),
            ),
          ],
        ),
      ),
    );
  }
}

/// The side menu: the business, and the screens of the side-menu sections
/// (master data, inventory, team) this member may use. Features whose backend
/// is not built yet carry the future-update badge and still open (to explain
/// they are coming).
class AppDrawer extends StatelessWidget {
  const AppDrawer({super.key, required this.access, this.current});

  final BusinessAccess access;
  final AppFeature? current;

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
    for (final section in NavSection.values.where((s) => s.placement == NavPlacement.drawer)) {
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
              context.go(feature.path);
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
