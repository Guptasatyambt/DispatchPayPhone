import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../core/features/feature_registry.dart';
import '../../core/l10n/l10n.dart';
import '../../core/tenancy/business_access.dart';
import '../../core/ui/async_views.dart';
import '../../core/ui/brand.dart';
import '../../core/ui/dashboard.dart';
import '../../core/ui/future_update.dart';
import '../auth/data/auth_providers.dart';
import '../auth/presentation/sign_out.dart';

/// Where members write for help. Set at build time
/// (`--dart-define=SUPPORT_EMAIL=…`); without it, help is not offered.
const supportEmail = String.fromEnvironment('SUPPORT_EMAIL');

bool get hasSupport => supportEmail.isNotEmpty;

Future<void> contactSupport() =>
    launchUrl(Uri(scheme: 'mailto', path: supportEmail, queryParameters: {'subject': 'DispatchPay'}));

void showAboutDispatchPay(BuildContext context) {
  final l10n = context.l10n;
  showAboutDialog(
    context: context,
    applicationName: l10n.appTitle,
    applicationIcon: Image.asset(brandLogoAsset, width: 48, height: 48, cacheWidth: 144),
    children: [Text(l10n.moreAboutBody)],
  );
}

/// The More tab: every screen not on another tab, in groups, with a short
/// line on what each is for; then settings, help, about and signing out.
class MoreScreen extends ConsumerStatefulWidget {
  const MoreScreen({super.key});

  /// The groups, in order, and the accent of each screen's badge.
  static const groups = <(NavSection, List<(AppFeature, BrandAccent)>)>[
    (
      NavSection.masterData,
      [
        (AppFeature.godowns, BrandAccent.blue),
        (AppFeature.products, BrandAccent.orange),
        (AppFeature.customers, BrandAccent.blue),
        (AppFeature.workers, BrandAccent.navy),
        (AppFeature.stock, BrandAccent.purple),
        (AppFeature.imports, BrandAccent.green),
        // (AppFeature.ownershipTransfer, BrandAccent.red),
      ],
    ),
    (
      NavSection.receivables,
      [
        // (AppFeature.invoices, BrandAccent.blue),
        (AppFeature.invoiceIssuance, BrandAccent.green),
        (AppFeature.creditNotes, BrandAccent.orange),
      ],
    ),
    (
      NavSection.insights,
      [
        (AppFeature.reports, BrandAccent.blue),
        (AppFeature.exports, BrandAccent.green),
        (AppFeature.reminders, BrandAccent.purple),
        (AppFeature.audit, BrandAccent.orange),
      ],
    ),
  ];

  static String groupTitle(AppLocalizations l10n, NavSection section) => switch (section) {
    NavSection.masterData => l10n.moreGroupBusiness,
    NavSection.insights => l10n.moreGroupReports,
    _ => section.label(l10n),
  };

  /// What a screen is for, in a few words.
  static String hint(AppLocalizations l10n, AppFeature feature) => switch (feature) {
    AppFeature.godowns => l10n.hintGodowns,
    AppFeature.products => l10n.hintProducts,
    AppFeature.customers => l10n.hintCustomers,
    AppFeature.workers => l10n.hintWorkers,
    AppFeature.stock => l10n.hintStock,
    AppFeature.imports => l10n.hintImports,
    AppFeature.ownershipTransfer => l10n.hintOwnershipTransfer,
    AppFeature.invoices => l10n.hintInvoices,
    AppFeature.invoiceIssuance => l10n.hintInvoiceIssuance,
    AppFeature.creditNotes => l10n.hintCreditNotes,
    AppFeature.reports => l10n.hintReports,
    AppFeature.exports => l10n.hintExports,
    AppFeature.reminders => l10n.hintReminders,
    AppFeature.audit => l10n.hintAudit,
    AppFeature.settings => l10n.hintSettings,
    AppFeature.offlineSync => l10n.hintOfflineSync,
    _ => '',
  };

  @override
  ConsumerState<MoreScreen> createState() => _MoreScreenState();
}

class _MoreScreenState extends ConsumerState<MoreScreen> {
  final _firstGroup = GlobalKey();

  @override
  Widget build(BuildContext context) {
    final access = ref.watch(businessAccessProvider).value;
    if (access == null) return const LoadingView();
    final l10n = context.l10n;
    final children = <Widget>[
      DashboardHeader(title: l10n.navMore, subtitle: l10n.moreSubtitle, showPeriod: false),
      const SizedBox(height: 16),
      _GrowBanner(
        onExplore: () {
          final target = _firstGroup.currentContext;
          if (target != null) Scrollable.ensureVisible(target, duration: const Duration(milliseconds: 300));
        },
      ),
    ];
    var first = true;
    for (final (section, features) in MoreScreen.groups) {
      final tiles = [
        for (final (feature, accent) in features)
          if (access.canSee(feature))
            _FeatureCard(
              icon: feature.icon,
              accent: accent,
              title: feature.label(l10n),
              hint: MoreScreen.hint(l10n, feature),
              future: !feature.available,
              onTap: () => context.go(feature.path),
            ),
      ];
      if (tiles.isEmpty) continue;
      children
        ..add(
          KeyedSubtree(
            key: first ? _firstGroup : null,
            child: DashboardSectionTitle(MoreScreen.groupTitle(l10n, section)),
          ),
        )
        ..add(TwoColumnGrid(gap: 10, children: tiles));
      first = false;
    }
    children
      ..add(DashboardSectionTitle(l10n.moreGroupSettings))
      ..add(
        TwoColumnGrid(
          gap: 10,
          children: [
            _FeatureCard(
              icon: Icons.settings,
              accent: BrandAccent.blue,
              title: AppFeature.settings.label(l10n),
              hint: MoreScreen.hint(l10n, AppFeature.settings),
              onTap: () => context.go('/settings'),
            ),
            _FeatureCard(
              icon: AppFeature.offlineSync.icon,
              accent: BrandAccent.green,
              title: AppFeature.offlineSync.label(l10n),
              hint: MoreScreen.hint(l10n, AppFeature.offlineSync),
              onTap: () => context.go(AppFeature.offlineSync.path),
            ),
            if (hasSupport)
              _FeatureCard(
                icon: Icons.headset_mic,
                accent: BrandAccent.blue,
                title: l10n.moreHelp,
                hint: l10n.hintHelp,
                onTap: contactSupport,
              ),
            _FeatureCard(
              icon: Icons.info,
              accent: BrandAccent.blue,
              title: l10n.moreAbout,
              hint: l10n.hintAbout,
              onTap: () => showAboutDispatchPay(context),
            ),
            _FeatureCard(
              icon: Icons.logout,
              accent: BrandAccent.red,
              title: l10n.settingsSignOut,
              hint: l10n.hintSignOut,
              onTap: () => confirmAndSignOut(context, ref, SignOutScope.thisDevice),
            ),
          ],
        ),
      );
    if (hasSupport) children.add(const NeedHelpBanner());
    return ListView(padding: const EdgeInsets.fromLTRB(16, 8, 16, 24), children: children);
  }
}

/// "Need help? Contact us", where support is set up.
class NeedHelpBanner extends StatelessWidget {
  const NeedHelpBanner({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return DashboardBanner(
      icon: Icons.headset_mic,
      iconAccent: BrandAccent.blue,
      title: l10n.moreNeedHelp,
      body: Text(l10n.moreNeedHelpBody),
      action: l10n.moreContactUs,
      onAction: contactSupport,
    );
  }
}

class _GrowBanner extends StatelessWidget {
  const _GrowBanner({required this.onExplore});

  final VoidCallback onExplore;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final blue = BrandAccent.blue;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        gradient: LinearGradient(colors: [blue.wash(context, strength: 0.16), blue.wash(context, strength: 0.06)]),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: blue.of(context).withValues(alpha: 0.2)),
      ),
      child: Row(
        children: [
          SizedBox(
            width: 84,
            height: 72,
            child: Stack(
              children: [
                Positioned(left: 0, bottom: 0, child: Icon(Icons.warehouse, size: 60, color: blue.of(context))),
                Positioned(
                  right: 0,
                  bottom: 2,
                  child: Icon(Icons.inventory_2, size: 30, color: BrandAccent.orange.of(context)),
                ),
                Positioned(
                  right: 10,
                  top: 0,
                  child: Icon(Icons.place, size: 22, color: BrandAccent.orange.of(context)),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l10n.moreGrowTitle,
                  style: theme.textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                    color: BrandAccent.navy.of(context),
                  ),
                ),
                const SizedBox(height: 2),
                Text(l10n.moreGrowBody, style: theme.textTheme.bodySmall),
                const SizedBox(height: 8),
                FilledButton(
                  style: FilledButton.styleFrom(
                    backgroundColor: BrandAccent.orange.of(context),
                    foregroundColor: Colors.white,
                    visualDensity: VisualDensity.compact,
                  ),
                  onPressed: onExplore,
                  child: Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Text(l10n.moreExplore),
                      const SizedBox(width: 4),
                      const Icon(Icons.arrow_forward, size: 16),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _FeatureCard extends StatelessWidget {
  const _FeatureCard({
    required this.icon,
    required this.accent,
    required this.title,
    required this.hint,
    required this.onTap,
    this.future = false,
  });

  final IconData icon;
  final BrandAccent accent;
  final String title;
  final String hint;
  final VoidCallback onTap;
  final bool future;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: theme.colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Row(
            children: [
              AccentBadge(icon: icon, accent: accent, size: 40),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                    ),
                    if (hint.isNotEmpty)
                      Text(
                        hint,
                        style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                      ),
                    if (future) ...[const SizedBox(height: 4), const FittedBox(child: FutureUpdateBadge())],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
