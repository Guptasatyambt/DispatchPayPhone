import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/generated/models/dashboard_count.dart';
import '../../../core/api/generated/models/dashboard_sales.dart';
import '../../../core/api/generated/models/order_summary.dart';
import '../../../core/data/dashboard_period.dart';
import '../../../core/data/dashboards.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/payments_dashboard.dart' show relativeDay, showFigure, wholeRupees;
import '../../shell/quick_actions.dart';
import '../data/order_repository.dart';
import 'order_detail_screen.dart';
import 'order_texts.dart';

/// The latest orders.
final recentOrdersProvider = FutureProvider.autoDispose<List<OrderSummary>>((ref) async {
  ref.watch(selectedBusinessProvider);
  final chunk = await ref.watch(orderRepositoryProvider).orders(null);
  return chunk.items.take(4).toList();
}, retry: noAutomaticRetry);

const _orderRead = 'ORDER_READ';
const _dispatchRead = 'DISPATCH_READ';

/// The Sales tab: orders, dispatches, returns and order value in the period
/// with their trend (from `/v1/dashboard/sales`), the sales actions, the
/// latest orders and the growth.
class SalesDashboard extends ConsumerWidget {
  const SalesDashboard({super.key});

  /// The tiles the member may use.
  static List<DashboardAction> actionsFor(BuildContext context, BusinessAccess access) {
    final l10n = context.l10n;
    return [
      if (QuickCreate.order.allowedFor(access))
        DashboardAction(
          label: l10n.salesDashNewOrder,
          icon: Icons.add_shopping_cart,
          accent: BrandAccent.green,
          onTap: () => QuickCreate.order.start(context),
        )
      else if (access.canSee(AppFeature.orders))
        DashboardAction(
          label: AppFeature.orders.label(l10n),
          icon: Icons.shopping_cart,
          accent: BrandAccent.green,
          onTap: () => context.go(AppFeature.orders.path),
        ),
      if (access.canSee(AppFeature.dispatches))
        DashboardAction(
          label: l10n.salesDashDispatchOrder,
          icon: Icons.local_shipping,
          accent: BrandAccent.blue,
          onTap: () => context.go(AppFeature.dispatches.path),
        ),
      if (access.canSee(AppFeature.returns))
        DashboardAction(
          label: l10n.salesDashProcessReturn,
          icon: Icons.assignment_return,
          accent: BrandAccent.red,
          onTap: () => context.go(AppFeature.returns.path),
        ),
      if (access.canSee(AppFeature.reports))
        DashboardAction(
          label: l10n.salesDashSalesReport,
          icon: Icons.bar_chart,
          accent: BrandAccent.blue,
          onTap: () => context.go(AppFeature.reports.path),
        ),
    ];
  }

  Future<void> _refresh(WidgetRef ref) async {
    ref
      ..invalidate(todayProvider)
      ..invalidate(salesDashboardProvider)
      ..invalidate(recentOrdersProvider);
    await ref
        .read(salesDashboardProvider(ref.read(dashboardPeriodProvider)).future)
        .catchError((_) => const DashboardSales());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(businessAccessProvider).value!;
    final l10n = context.l10n;
    final period = ref.watch(dashboardPeriodProvider);
    final dashboard = ref.watch(salesDashboardProvider(period));
    final readsOrders = access.has(_orderRead);
    final readsDispatches = access.has(_dispatchRead);
    final locale = Localizations.localeOf(context).languageCode;
    String count(DashboardCount? c) => Money.count(c?.current ?? 0, locale: locale);
    double? countChange(DashboardCount? c) => percentChange(c?.current, c?.previous);

    final cards = <Widget>[
      if (showFigure(dashboard, readsOrders, (d) => d.orders))
        _FigureCard(
          dashboard: dashboard,
          accent: BrandAccent.green,
          icon: Icons.shopping_cart,
          title: l10n.salesDashTotalOrders,
          value: (d) => Money.count(d.orders?.current ?? 0, locale: locale),
          change: (d) => percentChange(d.orders?.current, d.orders?.previous),
          target: access.canSee(AppFeature.orders) ? AppFeature.orders : null,
        ),
      if (showFigure(dashboard, readsDispatches, (d) => d.dispatched))
        _FigureCard(
          dashboard: dashboard,
          accent: BrandAccent.blue,
          icon: Icons.local_shipping,
          title: l10n.salesDashDispatched,
          value: (d) => count(d.dispatched),
          change: (d) => countChange(d.dispatched),
          target: access.canSee(AppFeature.dispatches) ? AppFeature.dispatches : null,
        ),
      if (showFigure(dashboard, readsDispatches, (d) => d.returns))
        _FigureCard(
          dashboard: dashboard,
          accent: BrandAccent.orange,
          icon: Icons.undo,
          title: AppFeature.returns.label(l10n),
          value: (d) => count(d.returns),
          change: (d) => countChange(d.returns),
          target: access.canSee(AppFeature.returns) ? AppFeature.returns : null,
        ),
      if (showFigure(dashboard, readsOrders, (d) => d.orders))
        _FigureCard(
          dashboard: dashboard,
          accent: BrandAccent.purple,
          icon: Icons.currency_rupee,
          title: l10n.salesDashTotalSales,
          value: (d) => wholeRupees(context, dashboardPaise(d.orders?.value) ?? 0),
          change: _valueChange,
          target: access.canSee(AppFeature.orders) ? AppFeature.orders : null,
        ),
    ];
    final actions = actionsFor(context, access);
    final growth = dashboard.value == null ? null : _valueChange(dashboard.value!);
    return RefreshIndicator(
      onRefresh: () => _refresh(ref),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          DashboardHeader(title: l10n.navSectionSales, subtitle: l10n.salesDashSubtitle),
          const SizedBox(height: 16),
          if (cards.isNotEmpty) TwoColumnGrid(children: cards),
          if (actions.isNotEmpty) ...[DashboardSectionTitle(l10n.dashQuickActions), ActionTiles(actions: actions)],
          if (access.canSee(AppFeature.orders)) ...[
            DashboardSectionTitle(l10n.hubHistoryOrders, onSeeAll: () => context.go(AppFeature.orders.path)),
            const _RecentOrders(),
          ],
          if (growth != null)
            DashboardBanner(
              icon: Icons.trending_up,
              iconAccent: growth >= 0 ? BrandAccent.green : BrandAccent.red,
              title: l10n.salesDashGrowth,
              body: TrendText(change: growth, days: period.days, suffix: l10n.dashVsPrevious(period.days)),
              action: l10n.salesDashViewInsights,
              onAction: access.canSee(AppFeature.reports) ? () => context.go(AppFeature.reports.path) : null,
            ),
        ],
      ),
    );
  }

  static double? _valueChange(DashboardSales d) =>
      percentChange(dashboardPaise(d.orders?.value), dashboardPaise(d.orders?.previousValue));
}

/// A figure of the Sales dashboard with its trend.
class _FigureCard extends ConsumerWidget {
  const _FigureCard({
    required this.dashboard,
    required this.accent,
    required this.icon,
    required this.title,
    required this.value,
    required this.change,
    required this.target,
  });

  final AsyncValue<DashboardSales> dashboard;
  final BrandAccent accent;
  final IconData icon;
  final String title;
  final String Function(DashboardSales d) value;
  final double? Function(DashboardSales d) change;
  final AppFeature? target;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(dashboardPeriodProvider);
    final trend = dashboard.value == null ? null : change(dashboard.value!);
    return StatCard(
      accent: accent,
      icon: icon,
      solidBadge: accent == BrandAccent.green,
      title: title,
      value: dashboard.whenData(value),
      trend: trend == null ? null : TrendText(change: trend, days: period.days),
      footer: StatFooter.none,
      onRetry: () => ref.invalidate(salesDashboardProvider(period)),
      onTap: target == null ? null : () => context.go(target!.path),
    );
  }
}

class _RecentOrders extends ConsumerWidget {
  const _RecentOrders();

  @override
  Widget build(BuildContext context, WidgetRef ref) => switch (ref.watch(recentOrdersProvider)) {
    AsyncValue(:final value?) when value.isEmpty => Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Text(context.l10n.ordersEmpty, textAlign: TextAlign.center),
    ),
    AsyncValue(:final value?) => Column(children: [for (final order in value) OrderRow(order: order)]),
    AsyncError() => DashboardRetry(onRetry: () => ref.invalidate(recentOrdersProvider)),
    _ => const DashboardLoading(),
  };
}

/// An order on a dashboard: number, customer, status, value and day.
class OrderRow extends ConsumerWidget {
  const OrderRow({super.key, required this.order});

  final OrderSummary order;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final status = order.status?.json;
    final accent = switch (status) {
      OrderStatus.fulfilled || OrderStatus.partiallyDispatched => BrandAccent.blue,
      OrderStatus.draft => BrandAccent.orange,
      OrderStatus.cancelled => BrandAccent.red,
      _ => BrandAccent.purple,
    };
    return DashboardRow(
      icon: Icons.shopping_cart,
      accent: accent,
      title: l10n.salesDashOrderNumber(order.number ?? ''),
      subtitle: order.customer?.name,
      badge: StatusChip(label: orderStatusLabel(l10n, status), tone: orderStatusTone(status)),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          MoneyText(
            order.total ?? 0,
            showPaise: false,
            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          Text(
            relativeDay(context, ref.watch(todayProvider), localDateOf(order.createdAt), order.createdAt),
            style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
          ),
        ],
      ),
      onTap: () async {
        await pushPage<void>(context, OrderDetailScreen(orderId: order.id!));
        ref
          ..invalidate(recentOrdersProvider)
          ..invalidate(salesDashboardProvider);
      },
    );
  }
}
