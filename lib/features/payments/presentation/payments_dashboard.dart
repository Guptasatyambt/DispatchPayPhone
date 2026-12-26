import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/generated/models/dashboard_daily_amount.dart';
import '../../../core/api/generated/models/dashboard_payments.dart';
import '../../../core/api/generated/models/payment_item_view.dart';
import '../../../core/data/dashboard_period.dart';
import '../../../core/data/dashboards.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../data/payments_repository.dart';
import 'payment_texts.dart';
import 'payments_screen.dart';

/// The latest money records shown on the Payments page.
final recentPaymentsProvider = FutureProvider.autoDispose<List<PaymentItemView>>((ref) async {
  ref.watch(selectedBusinessProvider);
  final chunk = await ref.watch(paymentsRepositoryProvider).payments(null);
  return chunk.items.take(PaymentsDashboard.recentCount).toList();
}, retry: noAutomaticRetry);

/// Read permissions the dashboard figures need (the backend sends null without them).
const paymentReadPermission = 'PAYMENT_READ';
const invoiceReadPermission = 'INVOICE_READ';

/// Rupees without paise, for figures on cards.
String wholeRupees(BuildContext context, int paise) =>
    Money.format(paise, locale: Localizations.localeOf(context).languageCode, showPaise: false);

/// A dashboard figure: shown while loading when the member holds its
/// permission, and once loaded when the backend sent it.
bool showFigure<D>(AsyncValue<D> dashboard, bool permitted, Object? Function(D value) field) => switch (dashboard) {
  AsyncValue(:final value?) => field(value) != null,
  _ => permitted,
};

/// The Payments tab: money received over a period, what is still owed, the
/// payment screens as tiles, the latest money in, and the most overdue
/// customer. The figures come from `/v1/dashboard/payments`.
class PaymentsDashboard extends ConsumerWidget {
  const PaymentsDashboard({super.key});

  static const recentCount = 5;

  /// The payment screens as tiles, in the design's order.
  static const actions = <(AppFeature, BrandAccent, IconData)>[
    (AppFeature.cashReceipts, BrandAccent.green, Icons.add_circle),
    (AppFeature.allocations, BrandAccent.orange, Icons.call_split),
    (AppFeature.cheques, BrandAccent.purple, Icons.edit_note),
    (AppFeature.bank, BrandAccent.navy, Icons.account_balance),
    (AppFeature.paymentClaims, BrandAccent.blue, Icons.credit_card),
  ];

  /// The shorter action name a tile shows.
  static String actionLabel(AppLocalizations l10n, AppFeature feature) => switch (feature) {
    AppFeature.cashReceipts => l10n.payDashActionRecord,
    AppFeature.paymentClaims => l10n.payDashActionClaim,
    AppFeature.cheques => l10n.payDashActionCheque,
    AppFeature.bank => l10n.payDashActionBank,
    _ => feature.label(l10n),
  };

  Future<void> _refresh(WidgetRef ref) async {
    ref
      ..invalidate(todayProvider)
      ..invalidate(paymentsDashboardProvider)
      ..invalidate(recentPaymentsProvider);
    await ref
        .read(paymentsDashboardProvider(ref.read(dashboardPeriodProvider)).future)
        .catchError((_) => const DashboardPayments());
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(businessAccessProvider).value!;
    final l10n = context.l10n;
    final period = ref.watch(dashboardPeriodProvider);
    final dashboard = ref.watch(paymentsDashboardProvider(period));
    final readsPayments = access.has(paymentReadPermission);
    final readsInvoices = access.has(invoiceReadPermission);
    final cards = <Widget>[
      if (showFigure(dashboard, readsPayments, (d) => d.received)) ReceivedCard(dashboard: dashboard),
      if (showFigure(dashboard, readsInvoices, (d) => d.outstanding)) ...[
        OutstandingCard(dashboard: dashboard, canOpen: access.canSee(AppFeature.invoices)),
        OverdueCard(dashboard: dashboard, canOpen: access.canSee(AppFeature.invoices)),
      ],
      if (showFigure(dashboard, readsPayments, (d) => d.unappliedTotal))
        UnappliedCard(dashboard: dashboard, canOpen: access.canSee(AppFeature.allocations)),
    ];
    final actions = [
      for (final (feature, accent, icon) in PaymentsDashboard.actions)
        if (access.canSee(feature))
          DashboardAction(
            label: actionLabel(l10n, feature),
            icon: icon,
            accent: accent,
            onTap: () => context.go(feature.path),
          ),
    ];

    return RefreshIndicator(
      onRefresh: () => _refresh(ref),
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          DashboardHeader(title: l10n.featurePayments, subtitle: l10n.payDashSubtitle),
          const SizedBox(height: 16),
          if (cards.isNotEmpty) ...[TwoColumnGrid(children: cards), const SizedBox(height: 16)],
          if (actions.isNotEmpty) ActionTiles(actions: actions),
          if (access.canSee(AppFeature.payments)) ...[
            DashboardSectionTitle(l10n.payDashRecent, onSeeAll: () => context.go(AppFeature.payments.path)),
            const _RecentPayments(),
          ],
          if (dashboard.value?.mostOverdue case final top?)
            DashboardBanner(
              icon: Icons.lightbulb_outline,
              title: l10n.payDashReminderTitle,
              body: Text(
                l10n.payDashReminderBody(wholeRupees(context, dashboardPaise(top.amount) ?? 0), top.customerName ?? ''),
              ),
              action: l10n.payDashView,
              onAction: access.canSee(AppFeature.reports) ? () => context.go(AppFeature.reports.path) : null,
            ),
        ],
      ),
    );
  }
}

/// Money received in the period, its trend and daily curve. Home passes no
/// dashboard of its own: this card reads the Payments one.
class ReceivedCard extends ConsumerWidget {
  const ReceivedCard({super.key, required this.dashboard, this.opensList = true});

  final AsyncValue<DashboardPayments> dashboard;

  /// Tapping opens the full list; off on the list itself.
  final bool opensList;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final period = ref.watch(dashboardPeriodProvider);
    final received = dashboard.value?.received;
    final change = percentChange(dashboardPaise(received?.current), dashboardPaise(received?.previous));
    return StatCard(
      accent: BrandAccent.green,
      icon: Icons.arrow_downward,
      solidBadge: true,
      title: context.l10n.payDashReceived,
      value: dashboard.whenData((d) => wholeRupees(context, dashboardPaise(d.received?.current) ?? 0)),
      trend: change == null ? null : TrendText(change: change, days: period.days),
      sparkline: [for (final day in received?.daily ?? const <DashboardDailyAmount>[]) dashboardPaise(day.amount) ?? 0],
      footer: StatFooter.none,
      onRetry: () => ref.invalidate(paymentsDashboardProvider(period)),
      onTap: opensList ? () => context.go(AppFeature.payments.path) : null,
    );
  }
}

/// A money figure of the Payments dashboard on a card.
class _MoneyCard extends ConsumerWidget {
  const _MoneyCard({
    required this.dashboard,
    required this.accent,
    required this.icon,
    required this.title,
    required this.amount,
    required this.target,
    required this.canOpen,
    this.note,
  });

  final AsyncValue<DashboardPayments> dashboard;
  final BrandAccent accent;
  final IconData icon;
  final String title;
  final String? Function(DashboardPayments d) amount;
  final AppFeature target;
  final bool canOpen;
  final String? note;

  @override
  Widget build(BuildContext context, WidgetRef ref) => StatCard(
    accent: accent,
    icon: icon,
    title: title,
    value: dashboard.whenData((d) => wholeRupees(context, dashboardPaise(amount(d)) ?? 0)),
    note: note,
    onRetry: () => ref.invalidate(paymentsDashboardProvider(ref.read(dashboardPeriodProvider))),
    onTap: canOpen ? () => context.go(target.path) : null,
  );
}

/// What customers owe on open invoices.
class OutstandingCard extends StatelessWidget {
  const OutstandingCard({super.key, required this.dashboard, required this.canOpen});

  final AsyncValue<DashboardPayments> dashboard;
  final bool canOpen;

  @override
  Widget build(BuildContext context) => _MoneyCard(
    dashboard: dashboard,
    accent: BrandAccent.blue,
    icon: Icons.account_balance_wallet,
    title: context.l10n.payDashOutstanding,
    amount: (d) => d.outstanding?.total,
    target: AppFeature.invoices,
    canOpen: canOpen,
  );
}

/// What is overdue, with the number of overdue invoices.
class OverdueCard extends StatelessWidget {
  const OverdueCard({super.key, required this.dashboard, required this.canOpen});

  final AsyncValue<DashboardPayments> dashboard;
  final bool canOpen;

  @override
  Widget build(BuildContext context) {
    final count = dashboard.value?.outstanding?.overdueInvoices;
    return _MoneyCard(
      dashboard: dashboard,
      accent: BrandAccent.orange,
      icon: Icons.schedule,
      title: context.l10n.payDashOverdue,
      amount: (d) => d.outstanding?.overdue,
      note: count == null ? null : context.l10n.payDashOverdueInvoices(count),
      target: AppFeature.invoices,
      canOpen: canOpen,
    );
  }
}

/// Money received but not yet applied to invoices.
class UnappliedCard extends StatelessWidget {
  const UnappliedCard({super.key, required this.dashboard, required this.canOpen});

  final AsyncValue<DashboardPayments> dashboard;
  final bool canOpen;

  @override
  Widget build(BuildContext context) => _MoneyCard(
    dashboard: dashboard,
    accent: BrandAccent.purple,
    icon: Icons.call_split,
    title: context.l10n.payDashUnapplied,
    amount: (d) => d.unappliedTotal,
    target: AppFeature.allocations,
    canOpen: canOpen,
  );
}

class _RecentPayments extends ConsumerWidget {
  const _RecentPayments();

  @override
  Widget build(BuildContext context, WidgetRef ref) => switch (ref.watch(recentPaymentsProvider)) {
    AsyncValue(:final value?) when value.isEmpty => Padding(
      padding: const EdgeInsets.symmetric(vertical: 24),
      child: Text(context.l10n.paymentsEmpty, textAlign: TextAlign.center),
    ),
    AsyncValue(:final value?) => Column(children: [for (final item in value) PaymentRow(item: item)]),
    AsyncError() => DashboardRetry(onRetry: () => ref.invalidate(recentPaymentsProvider)),
    _ => const DashboardLoading(),
  };
}

/// The accent and icon of a kind of money record.
(BrandAccent, IconData) paymentSourceStyle(String? source) => switch (source) {
  PaymentSource.cheque => (BrandAccent.blue, Icons.edit_note),
  PaymentSource.bankCredit => (BrandAccent.green, Icons.account_balance),
  _ => (BrandAccent.green, Icons.currency_rupee),
};

/// A money record on a dashboard: icon by kind, customer, reference, one
/// status pill, amount and when.
class PaymentRow extends ConsumerWidget {
  const PaymentRow({super.key, required this.item, this.allFacts = false, this.showDay = true, this.onTap});

  final PaymentItemView item;

  /// All four facts (claim, money, settlement, applied) instead of one pill.
  final bool allFacts;

  /// "Today, 2:30 PM" under the amount; off where a day heading says it.
  final bool showDay;

  /// Replaces opening the detail page and refreshing the dashboard.
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final source = item.source?.json;
    final (accent, icon) = paymentSourceStyle(source);
    final (status, tone) = paymentStatus(l10n, item);
    return DashboardRow(
      icon: icon,
      accent: accent,
      solidBadge: source != PaymentSource.cheque,
      title: item.customer?.name ?? l10n.bankNoCustomer,
      subtitle: [sourceLabel(l10n, source), item.number ?? item.reference].nonNulls.join(' · '),
      badge: allFacts ? PaymentFacts(item: item) : StatusChip(label: status, tone: tone),
      trailing: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          MoneyText(
            item.amount ?? 0,
            showPaise: false,
            style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
          ),
          if (showDay)
            Text(
              relativeDay(context, ref.watch(todayProvider), LocalDate.tryParse(item.date), item.createdAt),
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
            ),
        ],
      ),
      onTap:
          onTap ??
          () async {
            await pushPage<void>(context, PaymentDetailScreen(recordId: item.id!));
            ref
              ..invalidate(recentPaymentsProvider)
              ..invalidate(paymentsDashboardProvider);
          },
    );
  }
}

/// One pill for a money record: a reversal or bounce first, then where the money is.
(String, StatusTone) paymentStatus(AppLocalizations l10n, PaymentItemView item) {
  if (item.settlementStatus?.json == SettlementStatus.reversed) {
    return settlementState(l10n, SettlementStatus.reversed);
  }
  return switch (item.captureStatus?.json) {
    CaptureStatus.received => (l10n.payStatusReceived, StatusTone.success),
    CaptureStatus.cleared => (l10n.payCaptureCleared, StatusTone.info),
    final status => captureState(l10n, status),
  };
}

/// "Today, 2:30 PM", "Yesterday" or the date. The time shows only when
/// [entered] is today too.
String relativeDay(BuildContext context, LocalDate today, LocalDate? date, DateTime? entered) {
  final l10n = context.l10n;
  if (date == null) return '';
  if (date == today) {
    final created = entered?.toLocal();
    if (created != null && LocalDate.fromDateTime(created) == today) {
      final time = MaterialLocalizations.of(context).formatTimeOfDay(TimeOfDay.fromDateTime(created));
      return '${l10n.payDashToday}, $time';
    }
    return l10n.payDashToday;
  }
  if (date == today.addDays(-1)) return l10n.payDashYesterday;
  return date.format(Localizations.localeOf(context).toLanguageTag());
}
