import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/dashboard_queues.dart';
import '../../../core/api/generated/models/dashboard_sales.dart';
import '../../../core/data/dashboard_period.dart';
import '../../../core/data/dashboards.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../payments/presentation/payments_dashboard.dart';
import '../data/order_repository.dart';

/// Summary cards of the sales screens (milestone 23): counts over the
/// dashboard period from `/v1/dashboard/sales`, what is waiting from
/// `/v1/dashboard/home`, and what customers owe from
/// `/v1/dashboard/payments`. Each only for a member allowed to read it.
/// Credit notes get cards once the backend sends their figures (B4 in
/// milestoneplan.md).
const orderReadPermission = 'ORDER_READ';
const dispatchReadPermission = 'DISPATCH_READ';

enum SalesCards { orders, dispatches, returns, invoices }

/// The accent and icon of an order by its status, on rows and its page.
(BrandAccent, IconData) orderStyle(String? status) => (
  switch (status) {
    OrderStatus.fulfilled || OrderStatus.partiallyDispatched => BrandAccent.blue,
    OrderStatus.draft => BrandAccent.orange,
    OrderStatus.cancelled => BrandAccent.red,
    _ => BrandAccent.purple,
  },
  Icons.shopping_cart,
);

/// The cards for [screen]; empty for a member who may read none of them.
List<Widget> salesSummaryCards(BuildContext context, WidgetRef ref, SalesCards screen) {
  final access = ref.watch(businessAccessProvider).value;
  if (access == null) return const [];
  final l10n = context.l10n;
  final period = ref.watch(dashboardPeriodProvider);
  final locale = Localizations.localeOf(context).languageCode;
  String count(int? n) => Money.count(n ?? 0, locale: locale);

  List<Widget> sales({
    required String permission,
    required ({int? current, int? previous})? Function(DashboardSales d) figure,
    required BrandAccent accent,
    required IconData icon,
    required String title,
  }) {
    final dashboard = ref.watch(salesDashboardProvider(period));
    if (!showFigure(dashboard, access.has(permission), figure)) return const [];
    final value = dashboard.value == null ? null : figure(dashboard.value!);
    final change = percentChange(value?.current, value?.previous);
    return [
      StatCard(
        accent: accent,
        icon: icon,
        solidBadge: accent == BrandAccent.green,
        title: title,
        value: dashboard.whenData((d) => count(figure(d)?.current)),
        trend: change == null ? null : TrendText(change: change, days: period.days),
        footer: StatFooter.none,
        onTap: null,
        onRetry: () => ref.invalidate(salesDashboardProvider(period)),
      ),
    ];
  }

  List<Widget> queue({
    required String permission,
    required int? Function(DashboardQueues q) figure,
    required BrandAccent accent,
    required IconData icon,
    required String title,
  }) {
    final dashboard = ref.watch(homeDashboardProvider(period));
    if (!showFigure(dashboard, access.has(permission), (d) => d.queues == null ? null : figure(d.queues!))) {
      return const [];
    }
    return [
      StatCard(
        accent: accent,
        icon: icon,
        title: title,
        value: dashboard.whenData((d) => count(d.queues == null ? null : figure(d.queues!))),
        footer: StatFooter.none,
        onTap: null,
        onRetry: () => ref.invalidate(homeDashboardProvider(period)),
      ),
    ];
  }

  switch (screen) {
    case SalesCards.orders:
      final dashboard = ref.watch(salesDashboardProvider(period));
      final value = dashboard.value?.orders;
      final change = percentChange(dashboardPaise(value?.value), dashboardPaise(value?.previousValue));
      return [
        ...sales(
          permission: orderReadPermission,
          figure: (d) => d.orders == null ? null : (current: d.orders!.current, previous: d.orders!.previous),
          accent: BrandAccent.green,
          icon: Icons.shopping_cart,
          title: l10n.salesDashTotalOrders,
        ),
        if (showFigure(dashboard, access.has(orderReadPermission), (d) => d.orders?.value))
          StatCard(
            accent: BrandAccent.purple,
            icon: Icons.currency_rupee,
            title: l10n.salesDashTotalSales,
            value: dashboard.whenData((d) => wholeRupees(context, dashboardPaise(d.orders?.value) ?? 0)),
            trend: change == null ? null : TrendText(change: change, days: period.days),
            footer: StatFooter.none,
            onTap: null,
            onRetry: () => ref.invalidate(salesDashboardProvider(period)),
          ),
        ...queue(
          permission: orderReadPermission,
          figure: (q) => q.ordersToConfirm,
          accent: BrandAccent.blue,
          icon: Icons.description,
          title: l10n.homeOrdersToConfirm,
        ),
      ];
    case SalesCards.dispatches:
      return [
        ...sales(
          permission: dispatchReadPermission,
          figure: (d) =>
              d.dispatched == null ? null : (current: d.dispatched!.current, previous: d.dispatched!.previous),
          accent: BrandAccent.blue,
          icon: Icons.local_shipping,
          title: l10n.salesDashDispatched,
        ),
        ...queue(
          permission: dispatchReadPermission,
          figure: (q) => q.dispatchesPending,
          accent: BrandAccent.green,
          icon: Icons.pending_actions,
          title: l10n.homeDispatchesPending,
        ),
      ];
    case SalesCards.returns:
      return [
        ...sales(
          permission: dispatchReadPermission,
          figure: (d) => d.returns == null ? null : (current: d.returns!.current, previous: d.returns!.previous),
          accent: BrandAccent.orange,
          icon: Icons.undo,
          title: AppFeature.returns.label(l10n),
        ),
        ...queue(
          permission: dispatchReadPermission,
          figure: (q) => q.returnsToInspect,
          accent: BrandAccent.red,
          icon: Icons.fact_check,
          title: l10n.homeReturnsToInspect,
        ),
      ];
    case SalesCards.invoices:
      final payments = ref.watch(paymentsDashboardProvider(period));
      final readsInvoices = access.has(invoiceReadPermission);
      return [
        if (showFigure(payments, readsInvoices, (d) => d.outstanding?.total))
          OutstandingCard(dashboard: payments, canOpen: false),
        if (showFigure(payments, readsInvoices, (d) => d.outstanding?.overdue))
          OverdueCard(dashboard: payments, canOpen: false),
        ...queue(
          permission: invoiceReadPermission,
          figure: (q) => q.invoicesDue,
          accent: BrandAccent.orange,
          icon: Icons.receipt_long,
          title: l10n.homeInvoicesDue,
        ),
        ...queue(
          permission: invoiceReadPermission,
          figure: (q) => q.pricePending,
          accent: BrandAccent.purple,
          icon: Icons.price_change,
          title: l10n.homePricePending,
        ),
      ];
  }
}
