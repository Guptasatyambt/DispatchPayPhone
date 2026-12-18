import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/dashboard_home.dart';
import '../../../core/api/generated/models/dashboard_inventory.dart';
import '../../../core/data/dashboard_period.dart';
import '../../../core/data/dashboards.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../payments/presentation/money_summary.dart' show reportReadPermission;
import '../../payments/presentation/payments_dashboard.dart' show showFigure, wholeRupees;
import '../../reports/data/reports_repository.dart';

/// Summary cards of the master-data and stock screens (milestone 23): what
/// customers owe from `/v1/reports/summary` (`REPORT_READ`), and stock
/// counts from `/v1/dashboard/home` `inventory` (`STOCK_READ`). Totals of
/// customers and products wait for the lists to send them (B12 in
/// milestoneplan.md).
const stockReadPermission = 'STOCK_READ';

enum MasterCards { customers, products, stock, godowns }

/// The cards for [screen]; empty for a member who may read none of them.
List<Widget> masterSummaryCards(BuildContext context, WidgetRef ref, MasterCards screen) {
  final access = ref.watch(businessAccessProvider).value;
  if (access == null) return const [];
  final l10n = context.l10n;
  final locale = Localizations.localeOf(context).languageCode;

  Widget? inventory({
    required int? Function(DashboardInventory i) figure,
    required BrandAccent accent,
    required IconData icon,
    required String title,
  }) {
    final period = ref.watch(dashboardPeriodProvider);
    final dashboard = ref.watch(homeDashboardProvider(period));
    int? of(DashboardHome d) => d.inventory == null ? null : figure(d.inventory!);
    if (!showFigure(dashboard, access.has(stockReadPermission), of)) return null;
    return StatCard(
      accent: accent,
      icon: icon,
      title: title,
      value: dashboard.whenData((d) => Money.count(of(d) ?? 0, locale: locale)),
      footer: StatFooter.none,
      onTap: null,
      onRetry: () => ref.invalidate(homeDashboardProvider(period)),
    );
  }

  Widget? inStock() =>
      inventory(figure: (i) => i.inStock, accent: BrandAccent.green, icon: Icons.inventory_2, title: l10n.homeInStock);
  Widget? outOfStock() => inventory(
    figure: (i) => i.outOfStock,
    accent: BrandAccent.red,
    icon: Icons.warning_rounded,
    title: l10n.homeOutOfStock,
  );
  Widget? godowns() => inventory(
    figure: (i) => i.godowns,
    accent: BrandAccent.blue,
    icon: Icons.warehouse,
    title: AppFeature.godowns.label(l10n),
  );

  switch (screen) {
    case MasterCards.customers:
      if (!access.has(reportReadPermission)) return const [];
      final summary = ref.watch(summaryReportProvider(null));
      void retry() => ref.invalidate(summaryReportProvider(null));
      return [
        if (showFigure(summary, true, (s) => s.customersOwing))
          StatCard(
            accent: BrandAccent.purple,
            icon: Icons.people,
            title: l10n.customersCardOwing,
            value: summary.whenData((s) => Money.count(s.customersOwing ?? 0, locale: locale)),
            footer: StatFooter.none,
            onTap: null,
            onRetry: retry,
          ),
        if (showFigure(summary, true, (s) => s.totalOutstanding))
          StatCard(
            accent: BrandAccent.orange,
            icon: Icons.currency_rupee,
            title: l10n.payDashOutstanding,
            value: summary.whenData((s) => wholeRupees(context, s.totalOutstanding ?? 0)),
            footer: StatFooter.none,
            onTap: null,
            onRetry: retry,
          ),
      ];
    case MasterCards.products:
      return [?inStock(), ?outOfStock()];
    case MasterCards.stock:
      return [?inStock(), ?outOfStock(), ?godowns()];
    case MasterCards.godowns:
      return [?godowns(), ?inStock()];
  }
}
