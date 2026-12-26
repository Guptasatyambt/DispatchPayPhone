import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/generated/models/audit_event_view.dart';
import '../../core/api/generated/models/dashboard_home.dart';
import '../../core/api/generated/models/dashboard_queues.dart';
import '../../core/data/dashboard_period.dart';
import '../../core/data/dashboards.dart';
import '../../core/features/feature_registry.dart';
import '../../core/format/money.dart';
import '../../core/l10n/l10n.dart';
import '../../core/tenancy/business_access.dart';
import '../../core/tenancy/selected_business.dart';
import '../../core/time/clock.dart';
import '../../core/ui/async_views.dart';
import '../../core/ui/brand.dart';
import '../../core/ui/dashboard.dart';
import '../audit/data/audit_repository.dart';
import '../audit/presentation/audit_screen.dart';
import '../payments/presentation/payments_dashboard.dart'
    show invoiceReadPermission, paymentReadPermission, showFigure, wholeRupees;
import '../update/update_screens.dart';
import 'quick_actions.dart';

const _orderRead = 'ORDER_READ';
const _dispatchRead = 'DISPATCH_READ';
const _stockRead = 'STOCK_READ';

/// The latest changes in the business.
final recentActivityProvider = FutureProvider.autoDispose<List<AuditEventView>>((ref) async {
  ref.watch(selectedBusinessProvider);
  final chunk = await ref.watch(auditRepositoryProvider).events(null, size: 3);
  return chunk.items.take(3).toList();
}, retry: noAutomaticRetry);

/// Work waiting on someone, as the Home dashboard counts it.
class HomeQueue {
  const HomeQueue(this.count, this.permission, this.target, this.accent, this.icon, this.label);

  final int? Function(DashboardQueues q) count;

  /// The read permission the backend asks for this count.
  final String permission;
  final AppFeature target;
  final BrandAccent accent;
  final IconData icon;
  final String Function(AppLocalizations l10n) label;
}

/// Home: the business, a greeting, what is waiting on someone, quick
/// actions, inventory, how customers are paying and the latest activity.
/// The figures come from `/v1/dashboard/home`.
///
/// Each block is shown only to members who may read it. A worker who has
/// not been given any access yet is told so.
class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  /// The queues, in reading order of the slider: down each column, then
  /// across. The first two columns are the design's 2×2; the third slides in.
  static final queues = <HomeQueue>[
    HomeQueue(
      (q) => q.ordersToConfirm,
      _orderRead,
      AppFeature.orders,
      BrandAccent.blue,
      Icons.description,
      (l) => l.homeOrdersToConfirm,
    ),
    HomeQueue(
      (q) => q.dispatchesPending,
      _dispatchRead,
      AppFeature.dispatches,
      BrandAccent.green,
      Icons.local_shipping,
      (l) => l.homeDispatchesPending,
    ),
    HomeQueue(
      (q) => q.invoicesDue,
      invoiceReadPermission,
      AppFeature.invoices,
      BrandAccent.orange,
      Icons.receipt_long,
      (l) => l.homeInvoicesDue,
    ),
    HomeQueue(
      (q) => q.returnsToInspect,
      _dispatchRead,
      AppFeature.returns,
      BrandAccent.red,
      Icons.undo,
      (l) => l.homeReturnsToInspect,
    ),
    HomeQueue(
      (q) => q.pricePending,
      invoiceReadPermission,
      AppFeature.invoices,
      BrandAccent.purple,
      Icons.price_change,
      (l) => l.homePricePending,
    ),
    HomeQueue(
      (q) => q.overdueInvoices,
      invoiceReadPermission,
      AppFeature.invoices,
      BrandAccent.red,
      Icons.event_busy,
      (l) => l.homeOverdueInvoices,
    ),
  ];

  /// The quick actions of the design, each where the member may create it.
  static const quickActions = <(QuickCreate, BrandAccent, IconData)>[
    (QuickCreate.invoice, BrandAccent.navy, Icons.description),
    (QuickCreate.payment, BrandAccent.green, Icons.account_balance_wallet),
    (QuickCreate.order, BrandAccent.orange, Icons.shopping_cart),
    (QuickCreate.dispatch, BrandAccent.navy, Icons.local_shipping),
  ];

  static String quickLabel(AppLocalizations l10n, QuickCreate action) => switch (action) {
    QuickCreate.invoice => l10n.homeQuickCreateInvoice,
    QuickCreate.payment => l10n.homeQuickReceivePayment,
    QuickCreate.order => l10n.salesDashNewOrder,
    QuickCreate.dispatch => l10n.homeQuickDispatch,
  };

  static String greeting(AppLocalizations l10n, DateTime now) => switch (now.hour) {
    < 12 => l10n.homeGreetingMorning,
    < 17 => l10n.homeGreetingAfternoon,
    _ => l10n.homeGreetingEvening,
  };

  Future<void> _refresh(WidgetRef ref) async {
    ref
      ..invalidate(todayProvider)
      ..invalidate(homeDashboardProvider)
      ..invalidate(recentActivityProvider);
    await ref
        .read(homeDashboardProvider(ref.read(dashboardPeriodProvider)).future)
        .catchError((_) => const DashboardHome());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(businessAccessProvider).value;
    if (access == null) return const LoadingView();
    final l10n = context.l10n;
    final period = ref.watch(dashboardPeriodProvider);
    final dashboard = ref.watch(homeDashboardProvider(period));
    final queues = [
      for (final q in HomeScreen.queues)
        if (showFigure(dashboard, access.has(q.permission), (d) => d.queues == null ? null : q.count(d.queues!))) q,
    ];
    final actions = [
      for (final (action, accent, icon) in quickActions)
        if (action.allowedFor(access))
          DashboardAction(
            label: quickLabel(l10n, action),
            icon: icon,
            accent: accent,
            onTap: () => action.start(context),
          ),
    ];
    final showInventory = showFigure(dashboard, access.has(_stockRead), (d) => d.inventory);
    final showPayments = showFigure(
      dashboard,
      access.has(invoiceReadPermission),
      (d) => d.customerPayments?.totalOutstanding,
    );
    final now = ref.watch(clockProvider)().toLocal();

    return RefreshIndicator(
      onRefresh: () => _refresh(ref),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          _BusinessPicker(name: access.businessName),
          const SizedBox(height: 16),
          DashboardHeader(eyebrow: greeting(l10n, now), title: l10n.homeOverviewTitle),
          const UpdateAvailableBanner(),
          if (access.awaitingAccess)
            Card(
              margin: const EdgeInsets.only(top: 16),
              child: ListTile(
                leading: const Icon(Icons.hourglass_empty),
                title: Text(l10n.businessAwaitingAccess(access.businessName)),
              ),
            ),
          if (queues.isNotEmpty) ...[
            const SizedBox(height: 16),
            _QueueSlider(queues: queues, dashboard: dashboard, access: access),
          ],
          if (actions.isNotEmpty) ...[
            DashboardSectionTitle(l10n.dashQuickActions),
            ActionTiles(actions: actions, filled: true),
          ],
          if (showInventory) ...[
            DashboardSectionTitle(
              l10n.homeInventoryTitle,
              onSeeAll: access.canSee(AppFeature.stock) ? () => context.go(AppFeature.stock.path) : null,
            ),
            _InventoryRow(dashboard: dashboard),
          ],
          if (showPayments) ...[
            DashboardSectionTitle(
              l10n.homeCustomerPayments,
              onSeeAll: access.canSee(AppFeature.reports) ? () => context.go(AppFeature.reports.path) : null,
            ),
            _PaymentStatusCard(dashboard: dashboard, showReceived: access.has(paymentReadPermission)),
          ],
          if (access.canSee(AppFeature.audit)) ...[
            DashboardSectionTitle(l10n.hubHistoryActivity, onSeeAll: () => context.go(AppFeature.audit.path)),
            const _RecentActivity(),
          ],
          if (!access.awaitingAccess && queues.isEmpty && actions.isEmpty && !showInventory && !showPayments)
            Padding(
              padding: const EdgeInsets.only(top: 32),
              child: Text(l10n.homeNoTabs, textAlign: TextAlign.center),
            ),
        ],
      ),
    );
  }
}

/// The business the member is in; tapping it switches.
class _BusinessPicker extends StatelessWidget {
  const _BusinessPicker({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Material(
      color: BrandAccent.blue.wash(context, strength: 0.06),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: () => context.go('/businesses'),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
          child: Row(
            children: [
              Icon(Icons.business, color: theme.colorScheme.onSurfaceVariant),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  name,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w600),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Tooltip(message: context.l10n.businessSwitch, child: const Icon(Icons.keyboard_arrow_down)),
            ],
          ),
        ),
      ),
    );
  }
}

/// The queue cards two rows high, three columns wide. Two columns fill the
/// screen and the third peeks in from the right, to be slid into view.
class _QueueSlider extends ConsumerWidget {
  const _QueueSlider({required this.queues, required this.dashboard, required this.access});

  final List<HomeQueue> queues;
  final AsyncValue<DashboardHome> dashboard;
  final BusinessAccess access;

  static const _gap = 12.0;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final period = ref.watch(dashboardPeriodProvider);
    Widget card(HomeQueue q) => StatCard(
      accent: q.accent,
      icon: q.icon,
      title: q.label(l10n),
      value: dashboard.whenData((d) => Money.count(q.count(d.queues ?? const DashboardQueues()) ?? 0, locale: locale)),
      footer: StatFooter.chevron,
      onRetry: () => ref.invalidate(homeDashboardProvider(period)),
      onTap: access.canSee(q.target) ? () => context.go(q.target.path) : null,
    );
    final columns = [
      for (var i = 0; i < queues.length; i += 2) [queues[i], if (i + 1 < queues.length) queues[i + 1]],
    ];
    return LayoutBuilder(
      builder: (context, constraints) {
        // Two columns share the width; with more, each is a little narrower
        // so the next one shows at the edge.
        final width = columns.length <= 2 ? (constraints.maxWidth - _gap) / 2 : (constraints.maxWidth - 2 * _gap) / 1.8;
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          clipBehavior: Clip.none,
          physics: const BouncingScrollPhysics(),
          child: IntrinsicHeight(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                for (final (i, column) in columns.indexed) ...[
                  if (i > 0) const SizedBox(width: _gap),
                  SizedBox(
                    width: width,
                    child: Column(
                      children: [
                        Expanded(child: card(column.first)),
                        const SizedBox(height: _gap),
                        Expanded(child: column.length > 1 ? card(column[1]) : const SizedBox()),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          ),
        );
      },
    );
  }
}

/// Godowns, and products in stock or out of it, side by side.
class _InventoryRow extends ConsumerWidget {
  const _InventoryRow({required this.dashboard});

  final AsyncValue<DashboardHome> dashboard;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final period = ref.watch(dashboardPeriodProvider);
    AsyncValue<String> figure(int? Function(DashboardHome d) of) =>
        dashboard.whenData((d) => Money.count(of(d) ?? 0, locale: locale));
    void retry() => ref.invalidate(homeDashboardProvider(period));
    return IntrinsicHeight(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Expanded(
            child: _MiniStat(
              accent: BrandAccent.blue,
              icon: Icons.warehouse,
              value: figure((d) => d.inventory?.godowns),
              label: AppFeature.godowns.label(l10n),
              onRetry: retry,
              target: AppFeature.godowns,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _MiniStat(
              accent: BrandAccent.orange,
              icon: Icons.inventory_2,
              value: figure((d) => d.inventory?.inStock),
              label: l10n.homeInStock,
              onRetry: retry,
              target: AppFeature.stock,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: _MiniStat(
              accent: BrandAccent.red,
              icon: Icons.warning_rounded,
              value: figure((d) => d.inventory?.outOfStock),
              label: l10n.homeOutOfStock,
              onRetry: retry,
              target: AppFeature.stock,
            ),
          ),
        ],
      ),
    );
  }
}

class _MiniStat extends StatelessWidget {
  const _MiniStat({
    required this.accent,
    required this.icon,
    required this.value,
    required this.label,
    required this.onRetry,
    required this.target,
  });

  final BrandAccent accent;
  final IconData icon;
  final AsyncValue<String> value;
  final String label;
  final VoidCallback onRetry;
  final AppFeature target;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final failed = value.hasError && !value.hasValue;
    return Material(
      color: accent.wash(context, strength: 0.08),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(14),
        side: BorderSide(color: accent.of(context).withValues(alpha: 0.25)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(14),
        onTap: failed ? onRetry : () => context.go(target.path),
        child: Padding(
          padding: const EdgeInsets.all(10),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(icon, color: accent.of(context), size: 23),
                  const SizedBox(width: 8),
                  Flexible(
                    child: FittedBox(
                      fit: BoxFit.scaleDown,
                      child: Text(
                        value.value ?? (failed ? '—' : '…'),
                        style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700),
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 6),
              SizedBox(
                width: double.infinity,
                child: Text(
                  label,
                  textAlign: TextAlign.center,
                  style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// How much of what customers owe is still within its due date, as a ring,
/// beside the total owed and the money received in the period.
class _PaymentStatusCard extends ConsumerWidget {
  const _PaymentStatusCard({required this.dashboard, required this.showReceived});

  final AsyncValue<DashboardHome> dashboard;
  final bool showReceived;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final period = ref.watch(dashboardPeriodProvider);
    final payments = dashboard.value?.customerPayments;
    final total = dashboardPaise(payments?.totalOutstanding) ?? 0;
    final notDue = dashboardPaise(payments?.notDue) ?? 0;
    final share = total <= 0 ? null : (notDue / total).clamp(0.0, 1.0);
    final received = dashboardPaise(payments?.receivedInPeriod);
    final green = BrandAccent.green.of(context);
    final orange = BrandAccent.orange.of(context);
    final failed = dashboard.hasError && !dashboard.hasValue;

    Widget figure(Color dot, int? value, String label) => Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Icon(Icons.circle, size: 10, color: dot),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                FittedBox(
                  fit: BoxFit.scaleDown,
                  alignment: Alignment.centerLeft,
                  child: Text(
                    value != null ? wholeRupees(context, value) : (failed ? '—' : '…'),
                    style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w800),
                  ),
                ),
                Text(label, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
              ],
            ),
          ),
        ],
      ),
    );

    return Card(
      margin: EdgeInsets.zero,
      elevation: 0,
      color: theme.colorScheme.surfaceContainerLowest,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
        side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: failed ? () => ref.invalidate(homeDashboardProvider(period)) : null,
        child: Padding(
          padding: const EdgeInsets.all(14),
          child: Row(
            children: [
              SizedBox.square(
                dimension: 88,
                child: CustomPaint(
                  painter: _RingPainter(share ?? 0, green, green.withValues(alpha: 0.15)),
                  child: Center(
                    child: Text(
                      share == null ? (failed ? '—' : (dashboard.hasValue ? '0%' : '…')) : '${(share * 100).round()}%',
                      style: theme.textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w800),
                    ),
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Text(
                  l10n.homeWithinDue,
                  style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                ),
              ),
              const SizedBox(width: 8),
              Container(width: 1, height: 88, color: theme.colorScheme.outlineVariant),
              const SizedBox(width: 12),
              Expanded(
                flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    figure(green, dashboard.hasValue ? total : null, l10n.homeTotalReceivables),
                    if (showReceived) figure(orange, received, l10n.homeReceivedInPeriod(period.days)),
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

class _RingPainter extends CustomPainter {
  _RingPainter(this.share, this.color, this.track);

  final double share;
  final Color color;
  final Color track;

  @override
  void paint(Canvas canvas, Size size) {
    const stroke = 12.0;
    final rect = (Offset.zero & size).deflate(stroke / 2);
    final paint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = stroke
      ..strokeCap = StrokeCap.round;
    canvas.drawArc(rect, 0, 2 * math.pi, false, paint..color = track);
    if (share > 0) canvas.drawArc(rect, -math.pi / 2, 2 * math.pi * share, false, paint..color = color);
  }

  @override
  bool shouldRepaint(_RingPainter old) => old.share != share || old.color != color || old.track != track;
}

class _RecentActivity extends ConsumerWidget {
  const _RecentActivity();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final theme = Theme.of(context);
    return switch (ref.watch(recentActivityProvider)) {
      AsyncValue(:final value?) when value.isEmpty => Padding(
        padding: const EdgeInsets.symmetric(vertical: 24),
        child: Text(context.l10n.auditEmpty, textAlign: TextAlign.center),
      ),
      AsyncValue(:final value?) => Card(
        margin: EdgeInsets.zero,
        elevation: 0,
        color: theme.colorScheme.surfaceContainerLowest,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(16),
          side: BorderSide(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.6)),
        ),
        clipBehavior: Clip.antiAlias,
        child: Column(
          children: [
            for (final (i, event) in value.indexed) ...[
              if (i > 0) const Divider(height: 1, indent: 16, endIndent: 16),
              AuditEventTile(event: event),
            ],
          ],
        ),
      ),
      AsyncError() => DashboardRetry(onRetry: () => ref.invalidate(recentActivityProvider)),
      _ => const DashboardLoading(),
    };
  }
}
