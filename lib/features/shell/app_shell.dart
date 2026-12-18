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
import '../../core/ui/brand.dart';
import '../../core/ui/future_update.dart';
import '../auth/data/auth_providers.dart';
import '../auth/presentation/sign_out.dart';
import '../master_data/presentation/common.dart';
import '../notifications/presentation/notifications_screen.dart';
import '../sync/presentation/sync_screen.dart';
import '../voice/presentation/voice_screen.dart';
import 'more_screen.dart';

/// Scaffold around every screen of a business: the bottom tabs (Home,
/// Payments, Sales, More), the side menu, the account menu at the top right
/// and the voice microphone docked in the bottom bar.
///
/// Back on a screen returns to its tab's page; back on a tab's page returns
/// to Home, and only Home leaves the app.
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
    final place = ShellPlace.of(location);
    final tabs = access?.bottomTabs ?? const <AppTab>[];
    final voice = access != null && access.canSee(AppFeature.voiceCommands);
    final back = place.backTarget;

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
          leading: place.isRoot ? null : BackButton(onPressed: () => context.go(back)),
          // A tab's page shows the brand, as in the design, over the business
          // it is in (so a switch is visible; Home has its own business
          // picker); screens show their name.
          title: place.isRoot && access != null
              ? Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    BrandWordmark(name: l10n.appTitle, height: 30),
                    if (place.tab != AppTab.home)
                      Text(
                        access.businessName,
                        style: Theme.of(
                          context,
                        ).textTheme.labelSmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                  ],
                )
              : Text(
                  place.feature?.label(l10n) ?? access?.businessName ?? l10n.appTitle,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
          actions: [
            if (access != null) ...[const NotificationsBell(), const AccountButton()],
          ],
        ),
        drawer: access == null ? null : AppDrawer(access: access, location: location),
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
                backgroundColor: BrandAccent.green.of(context),
                foregroundColor: Colors.white,
                onPressed: () => pushPage<void>(context, const VoiceScreen()),
                child: const Icon(Icons.mic, size: 28),
              )
            : null,
        floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
        bottomNavigationBar: access == null
            ? null
            : AppBottomTabs(tabs: tabs, selected: place.tab, notched: voice, onSelected: (tab) => context.go(tab.path)),
      ),
    );
  }
}

/// Where in the shell a location is: the tab it belongs to, and the feature
/// screen shown (none on a tab's own page).
class ShellPlace {
  const ShellPlace({required this.tab, this.feature, this.isRoot = false});

  final AppTab tab;
  final AppFeature? feature;

  /// A tab's own page.
  final bool isRoot;

  static ShellPlace of(String location) {
    for (final tab in AppTab.values) {
      if (location == tab.path) return ShellPlace(tab: tab, isRoot: true);
    }
    if (location == '/settings') return const ShellPlace(tab: AppTab.more, feature: AppFeature.settings);
    final segments = Uri.parse(location).pathSegments;
    final feature = segments.length >= 2 && segments.first == 'f' ? AppFeature.byName(segments[1]) : null;
    return ShellPlace(tab: feature == null ? AppTab.home : AppTab.of(feature), feature: feature);
  }

  /// Where back leads: a screen's tab page, and from a tab's page, Home.
  String get backTarget => isRoot ? AppTab.home.path : tab.path;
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

  final List<AppTab> tabs;
  final AppTab selected;
  final bool notched;
  final ValueChanged<AppTab> onSelected;

  @override
  Widget build(BuildContext context) {
    final items = <Widget>[
      for (final tab in tabs)
        Expanded(
          child: _TabButton(tab: tab, selected: tab == selected, onTap: () => onSelected(tab)),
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
  const _TabButton({required this.tab, required this.selected, required this.onTap});

  final AppTab tab;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final color = selected ? BrandAccent.green.of(context) : theme.colorScheme.onSurfaceVariant;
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
            Icon(selected ? tab.selectedIcon : tab.icon, color: color),
            const SizedBox(height: 2),
            Text(
              tab.label(context.l10n),
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: theme.textTheme.labelMedium?.copyWith(color: color, fontWeight: selected ? FontWeight.w700 : null),
            ),
            const SizedBox(height: 4),
            // The underline of the selected tab, as in the design.
            AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              height: 3,
              width: selected ? 48 : 0,
              decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(2)),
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

/// The side menu of the design: the brand, the business and the member's
/// role (tap to switch business), the main places, settings, help, about and
/// signing out. Every other screen is on the More tab.
class AppDrawer extends ConsumerWidget {
  const AppDrawer({super.key, required this.access, required this.location});

  final BusinessAccess access;
  final String location;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final email = ref.watch(meProvider).value?.email;
    void go(String path) {
      Navigator.of(context).pop();
      context.go(path);
    }

    final entries = <(IconData, BrandAccent, String, String)>[
      (Icons.home, BrandAccent.blue, AppTab.home.label(l10n), AppTab.home.path),
      if (access.canUse(NavSection.payments))
        (Icons.currency_rupee, BrandAccent.green, AppTab.payments.label(l10n), AppTab.payments.path),
      if (access.canSee(AppFeature.invoices))
        (Icons.description, BrandAccent.blue, AppFeature.invoices.label(l10n), AppFeature.invoices.path),
      if (access.canUse(NavSection.sales))
        (Icons.shopping_cart, BrandAccent.orange, AppTab.sales.label(l10n), AppTab.sales.path),
      if (access.canSee(AppFeature.stock))
        (Icons.inventory_2, BrandAccent.purple, NavSection.inventory.label(l10n), AppFeature.stock.path),
      if (access.canSee(AppFeature.customers))
        (Icons.people, BrandAccent.blue, AppFeature.customers.label(l10n), AppFeature.customers.path),
      if (access.canSee(AppFeature.godowns))
        (Icons.warehouse, BrandAccent.green, AppFeature.godowns.label(l10n), AppFeature.godowns.path),
      if (access.canSee(AppFeature.reports))
        (Icons.trending_up, BrandAccent.blue, l10n.moreGroupReports, AppFeature.reports.path),
      (Icons.settings, BrandAccent.navy, AppFeature.settings.label(l10n), '/settings'),
      (Icons.grid_view_rounded, BrandAccent.navy, l10n.drawerAllFeatures, AppTab.more.path),
    ];
    final initials = access.businessName
        .split(RegExp(r'\s+'))
        .where((w) => w.isNotEmpty)
        .take(2)
        .map((w) => w.characters.first.toUpperCase())
        .join();

    return Drawer(
      child: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: EdgeInsets.zero,
                children: [
                  // The brand on a wash with the logo's swoosh colours along the edge.
                  Container(
                    padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                        colors: [theme.colorScheme.surface, BrandAccent.blue.wash(context, strength: 0.12)],
                      ),
                      border: Border(bottom: BorderSide(color: BrandAccent.orange.of(context), width: 3)),
                    ),
                    child: BrandWordmark(name: l10n.appTitle, height: 34),
                  ),
                  ListTile(
                    contentPadding: const EdgeInsets.fromLTRB(16, 12, 8, 12),
                    leading: CircleAvatar(
                      radius: 26,
                      backgroundColor: BrandAccent.green.of(context),
                      foregroundColor: Colors.white,
                      child: Text(initials, style: const TextStyle(fontWeight: FontWeight.w700)),
                    ),
                    title: Text(
                      access.businessName,
                      style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    subtitle: Text(
                      [access.isOwner ? l10n.businessRoleOwner : l10n.businessRoleWorker, ?email].join(' · '),
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                    ),
                    trailing: IconButton(
                      tooltip: l10n.businessSwitch,
                      icon: const Icon(Icons.keyboard_arrow_down),
                      onPressed: () => go('/businesses'),
                    ),
                  ),
                  for (final (icon, accent, label, path) in entries)
                    _DrawerEntry(
                      icon: icon,
                      accent: accent,
                      label: label,
                      selected: location == path,
                      onTap: () => go(path),
                    ),
                  if (hasSupport)
                    _DrawerEntry(
                      icon: Icons.headset_mic,
                      accent: BrandAccent.blue,
                      label: l10n.moreHelp,
                      onTap: contactSupport,
                    ),
                  _DrawerEntry(
                    icon: Icons.info,
                    accent: BrandAccent.blue,
                    label: l10n.drawerAbout(l10n.appTitle),
                    onTap: () => showAboutDispatchPay(context),
                  ),
                  const Divider(),
                  ListTile(
                    leading: Icon(Icons.logout, color: BrandAccent.red.of(context)),
                    title: Text(l10n.settingsSignOut, style: TextStyle(color: BrandAccent.red.of(context))),
                    onTap: () => confirmAndSignOut(context, ref, SignOutScope.thisDevice),
                  ),
                ],
              ),
            ),
            if (hasSupport) const Padding(padding: EdgeInsets.fromLTRB(12, 0, 12, 12), child: NeedHelpBanner()),
          ],
        ),
      ),
    );
  }
}

class _DrawerEntry extends StatelessWidget {
  const _DrawerEntry({
    required this.icon,
    required this.accent,
    required this.label,
    required this.onTap,
    this.selected = false,
  });

  final IconData icon;
  final BrandAccent accent;
  final String label;
  final VoidCallback onTap;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final blue = BrandAccent.blue.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 1),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        selected: selected,
        selectedTileColor: BrandAccent.blue.wash(context, strength: 0.12),
        leading: Icon(icon, color: accent.of(context)),
        title: Text(
          label,
          style: theme.textTheme.titleSmall?.copyWith(
            color: selected ? blue : null,
            fontWeight: selected ? FontWeight.w700 : FontWeight.w500,
          ),
        ),
        trailing: selected ? null : const Icon(Icons.chevron_right),
        onTap: onTap,
      ),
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
