import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/aging_amounts.dart';
import '../../../core/api/generated/models/aging_customer_row.dart';
import '../../../core/api/generated/models/near_expiry_row.dart';
import '../../../core/api/generated/models/near_expiry_row_status.dart';
import '../../../core/api/generated/models/unmatched_bank_credit_row.dart';
import '../../../core/api/generated/models/unmatched_claim_row.dart';
import '../../../core/api/generated/models/unmatched_payment_row.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/payment_texts.dart';
import '../../receivables/presentation/invoices_screen.dart';
import '../../stock/presentation/movements_screen.dart';
import '../../stock/presentation/stock_screen.dart' show GodownFilter;
import '../data/reports_repository.dart';
import 'exports_screen.dart';
import 'report_texts.dart';

/// The reports as of a date (today by default): what customers owe, how late
/// it is by customer, money not yet matched to invoices, and stock batches
/// that expired or soon will.
/// Members who may export open a CSV export of the report shown.
class ReportsScreen extends ConsumerStatefulWidget {
  const ReportsScreen({super.key});

  @override
  ConsumerState<ReportsScreen> createState() => _ReportsScreenState();
}

class _ReportsScreenState extends ConsumerState<ReportsScreen> {
  ReportKind _report = ReportKind.summary;

  /// Null: today in the business's time zone (the backend's default).
  LocalDate? _asOf;

  /// Near expiry only. Null days: the business's own window, from settings.
  int? _days;
  String? _godownId;

  NearExpiryQuery get _expiryQuery => (asOf: _asOf, days: _days, godownId: _godownId);

  Future<void> _pickDate() async {
    final today = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
    final current = _asOf ?? today;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(today.year, today.month, today.day),
    );
    if (picked == null || !mounted) return;
    final date = LocalDate.fromDateTime(picked);
    setState(() => _asOf = date == today ? null : date);
  }

  void _refresh() => switch (_report) {
    ReportKind.summary => ref.invalidate(summaryReportProvider(_asOf)),
    ReportKind.aging => ref.invalidate(agingReportProvider(_asOf)),
    ReportKind.unmatched => ref.invalidate(unmatchedReportProvider(_asOf)),
    ReportKind.nearExpiry => ref.invalidate(nearExpiryReportProvider(_expiryQuery)),
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final canExport = holds(ref, 'EXPORT_CREATE');
    const accents = {
      ReportKind.summary: BrandAccent.navy,
      ReportKind.aging: BrandAccent.orange,
      ReportKind.unmatched: BrandAccent.purple,
      ReportKind.nearExpiry: BrandAccent.red,
    };
    final header = ListPageHeader(
      title: l10n.featureReports,
      subtitle: l10n.reportsListSubtitle,
      showPeriod: false,
      search: FilterPills<ReportKind>(
        options: [
          for (final r in ReportKind.values) (value: r, label: reportLabel(l10n, r), accent: accents[r]!, icon: null),
        ],
        selected: _report,
        onSelected: (r) => setState(() => _report = r),
      ),
      filters: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          AccentFilterPill(
            label: _asOf == null ? l10n.reportsAsOfToday : l10n.reportsAsOf(_asOf!.format(locale)),
            icon: Icons.event_outlined,
            accent: BrandAccent.blue,
            selected: _asOf != null,
            onTap: _pickDate,
          ),
          if (_asOf != null)
            AccentFilterPill(
              label: l10n.reportsToday,
              icon: Icons.today_outlined,
              selected: false,
              onTap: () => setState(() => _asOf = null),
            ),
          if (_report == ReportKind.nearExpiry) ...[
            FilterMenuChip<int>(
              label: l10n.nearExpiryDefaultDays,
              icon: Icons.hourglass_bottom_outlined,
              options: const [null, 7, 15, 30, 60, 90, 180],
              optionLabel: (days) => days == null ? l10n.nearExpiryDefaultDays : l10n.nearExpiryWithin(days),
              selected: _days,
              onSelected: (days) => setState(() => _days = days),
            ),
            GodownFilter(
              godowns: ref.watch(allGodownsProvider).value,
              value: _godownId,
              onChanged: (id) => setState(() => _godownId = id),
            ),
          ],
        ],
      ),
    );
    return DesignScaffold(
      body: RefreshIndicator(
        onRefresh: () async => _refresh(),
        child: ListView(
          padding: designListPadding,
          children: [
            header,
            const SizedBox(height: 16),
            switch (_report) {
              ReportKind.summary => _SummaryView(asOf: _asOf),
              ReportKind.aging => _AgingView(asOf: _asOf),
              ReportKind.unmatched => _UnmatchedView(asOf: _asOf),
              ReportKind.nearExpiry => _NearExpiryView(query: _expiryQuery),
            },
          ],
        ),
      ),
      floatingActionButton: canExport
          ? FloatingActionButton.extended(
              onPressed: () => pushPage<void>(context, ExportsScreen(report: _report, asOf: _asOf)),
              icon: const Icon(Icons.file_download_outlined),
              label: Text(l10n.reportExport),
            )
          : null,
    );
  }
}

/// Shows [value] once loaded, with the usual loading and error views sized
/// to sit inside the page's list.
Widget _loaded<T>(AsyncValue<T> value, VoidCallback onRetry, Widget Function(T data) builder) => switch (value) {
  AsyncValue(:final value?) => builder(value),
  AsyncError(:final error) => SizedBox(
    height: 280,
    child: ErrorView(error: error, onRetry: onRetry),
  ),
  _ => const SizedBox(height: 200, child: LoadingView()),
};

/// A note under a report, in the muted caption style.
class _Caption extends StatelessWidget {
  const _Caption(this.text);

  final String text;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(4, 0, 4, 12),
    child: Text(
      text,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(color: Theme.of(context).colorScheme.onSurfaceVariant),
    ),
  );
}

class _SummaryView extends ConsumerWidget {
  const _SummaryView({required this.asOf});

  final LocalDate? asOf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final provider = summaryReportProvider(asOf);
    void retry() => ref.invalidate(provider);
    StatCard card(BrandAccent accent, IconData icon, String title, String value, {bool solid = false}) => StatCard(
      accent: accent,
      icon: icon,
      title: title,
      value: AsyncData(value),
      solidBadge: solid,
      footer: StatFooter.none,
      onTap: null,
      onRetry: retry,
    );
    return _loaded(ref.watch(provider), retry, (summary) {
      final overdue = summary.overdueAmount ?? 0;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TwoColumnGrid(
            children: [
              card(
                BrandAccent.navy,
                Icons.account_balance_wallet_outlined,
                l10n.reportTotalOutstanding,
                Money.format(summary.totalOutstanding ?? 0, locale: lang),
                solid: true,
              ),
              card(
                BrandAccent.red,
                Icons.warning_amber_rounded,
                l10n.reportOverdueAmount,
                Money.format(overdue, locale: lang),
                solid: overdue > 0,
              ),
              card(
                BrandAccent.blue,
                Icons.receipt_long_outlined,
                l10n.reportOpenInvoices,
                Money.count(summary.openInvoices ?? 0, locale: lang),
              ),
              card(
                BrandAccent.orange,
                Icons.schedule_outlined,
                l10n.reportOverdueInvoices,
                Money.count(summary.overdueInvoices ?? 0, locale: lang),
              ),
              card(
                BrandAccent.purple,
                Icons.people_outline,
                l10n.reportCustomersOwing,
                Money.count(summary.customersOwing ?? 0, locale: lang),
              ),
            ],
          ),
          const SizedBox(height: 16),
          _Caption(l10n.reportSummaryHelp),
        ],
      );
    });
  }
}

/// The buckets of [a], earliest first, as label and amount.
List<(String, int)> _buckets(AppLocalizations l10n, AgingAmounts? a) => [
  (l10n.agingNotDue, a?.notDue ?? 0),
  (l10n.aging1To30, a?.days1To30 ?? 0),
  (l10n.aging31To60, a?.days31To60 ?? 0),
  (l10n.aging61To90, a?.days61To90 ?? 0),
  (l10n.agingOver90, a?.daysOver90 ?? 0),
];

class _AgingView extends ConsumerWidget {
  const _AgingView({required this.asOf});

  final LocalDate? asOf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final bold = theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold);
    final canOpen = holds(ref, 'INVOICE_READ');
    return _loaded(ref.watch(agingReportProvider(asOf)), () => ref.invalidate(agingReportProvider(asOf)), (aging) {
      final customers = aging.customers ?? const <AgingCustomerRow>[];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          DetailSection(
            title: l10n.agingAllCustomers,
            children: [
              for (final (label, amount) in _buckets(l10n, aging.total)) DetailRow(label, MoneyText(amount)),
              DetailRow(l10n.orderTotal, MoneyText(aging.total?.total ?? 0, style: bold)),
            ],
          ),
          const SizedBox(height: 8),
          DashboardSectionTitle(l10n.featureCustomers),
          const SizedBox(height: 8),
          if (customers.isEmpty) EmptyView(message: l10n.agingEmpty),
          for (final row in customers)
            _AgingCustomerTile(
              row: row,
              onTap: canOpen && row.customerId != null
                  ? () => pushPage<void>(
                      context,
                      InvoicesScreen(customerId: row.customerId, customerName: row.customerName ?? ''),
                    )
                  : null,
            ),
        ],
      );
    });
  }
}

class _AgingCustomerTile extends StatelessWidget {
  const _AgingCustomerTile({required this.row, this.onTap});

  final AgingCustomerRow row;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final late = (row.amounts?.daysOver90 ?? 0) > 0 || (row.amounts?.days61To90 ?? 0) > 0;
    final accent = late ? BrandAccent.red : BrandAccent.orange;
    final buckets = [
      for (final (label, amount) in _buckets(l10n, row.amounts))
        if (amount != 0) '$label ${Money.format(amount, locale: locale)}',
    ];
    return DashboardRow(
      icon: Icons.storefront_outlined,
      accent: accent,
      title: row.customerName ?? '',
      subtitle: l10n.agingOpenInvoices(row.openInvoices ?? 0),
      badge: buckets.isEmpty
          ? null
          : Padding(
              padding: const EdgeInsets.only(top: 2),
              child: Text(
                buckets.join('\n'),
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
              ),
            ),
      trailing: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: MoneyText(
          row.amounts?.total ?? 0,
          style: theme.textTheme.titleSmall?.copyWith(
            fontWeight: FontWeight.w700,
            color: late ? accent.of(context) : null,
          ),
        ),
      ),
      onTap: onTap,
    );
  }
}

class _UnmatchedView extends ConsumerWidget {
  const _UnmatchedView({required this.asOf});

  final LocalDate? asOf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final lang = Localizations.localeOf(context).languageCode;
    String day(String? wire) => LocalDate.tryParse(wire)?.format(locale) ?? '';
    Widget none() => Padding(
      padding: const EdgeInsets.fromLTRB(4, 0, 4, 8),
      child: Text(l10n.unmatchedNone, style: theme.textTheme.bodySmall),
    );
    Widget amount(int paise) => Padding(padding: const EdgeInsets.only(right: 8), child: RowAmount(paise));
    Widget header(String title, int total) => Padding(
      padding: const EdgeInsets.fromLTRB(0, 8, 0, 8),
      child: Row(
        children: [
          Expanded(child: DashboardSectionTitle(title)),
          MoneyText(total, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
        ],
      ),
    );
    return _loaded(ref.watch(unmatchedReportProvider(asOf)), () => ref.invalidate(unmatchedReportProvider(asOf)), (u) {
      final payments = u.unappliedPayments ?? const <UnmatchedPaymentRow>[];
      final credits = u.unassignedBankCredits ?? const <UnmatchedBankCreditRow>[];
      final claims = u.openClaims ?? const <UnmatchedClaimRow>[];
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          _Caption(l10n.unmatchedHelp),
          header(l10n.unmatchedPayments, u.unappliedTotal ?? 0),
          if (payments.isEmpty) none(),
          for (final p in payments)
            DashboardRow(
              icon: Icons.payments_outlined,
              accent: BrandAccent.green,
              title: p.customerName ?? '',
              subtitle: [p.number ?? '', sourceLabel(l10n, p.kind), day(p.receivedOn)].join(' · '),
              badge: Text(
                l10n.unmatchedUnappliedOf(
                  Money.format(p.unappliedAmount ?? 0, locale: lang),
                  Money.format(p.amount ?? 0, locale: lang),
                ),
                style: theme.textTheme.bodySmall?.copyWith(color: BrandAccent.orange.of(context)),
              ),
              trailing: amount(p.unappliedAmount ?? 0),
            ),
          header(l10n.unmatchedBankCredits, u.unassignedTotal ?? 0),
          if (credits.isEmpty) none(),
          for (final c in credits)
            DashboardRow(
              icon: Icons.account_balance_outlined,
              accent: BrandAccent.blue,
              title: c.reference ?? c.number ?? '',
              subtitle: [c.number ?? '', day(c.txnDate)].join(' · '),
              trailing: amount(c.amount ?? 0),
            ),
          header(l10n.unmatchedClaims, u.openClaimsTotal ?? 0),
          if (claims.isEmpty) none(),
          for (final c in claims)
            DashboardRow(
              icon: Icons.fact_check_outlined,
              accent: BrandAccent.purple,
              title: c.customerName ?? '',
              subtitle: [c.number ?? '', methodLabel(l10n, c.method), day(c.paidOn), ?c.reference].join(' · '),
              trailing: amount(c.amount ?? 0),
            ),
        ],
      );
    });
  }
}

class _NearExpiryView extends ConsumerWidget {
  const _NearExpiryView({required this.query});

  final NearExpiryQuery query;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final lang = Localizations.localeOf(context).languageCode;
    final provider = nearExpiryReportProvider(query);
    final canOpen = holds(ref, 'STOCK_READ');
    void retry() => ref.invalidate(provider);
    StatCard card(BrandAccent accent, IconData icon, String title, String value, {bool solid = false}) => StatCard(
      accent: accent,
      icon: icon,
      title: title,
      value: AsyncData(value),
      solidBadge: solid,
      footer: StatFooter.none,
      onTap: null,
      onRetry: retry,
    );
    return _loaded(ref.watch(provider), retry, (report) {
      final rows = report.rows ?? const <NearExpiryRow>[];
      final totals = report.totals;
      final expired = totals?.expiredBatches ?? 0;
      return Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          TwoColumnGrid(
            children: [
              card(
                BrandAccent.red,
                Icons.event_busy_outlined,
                l10n.nearExpiryExpiredBatches,
                Money.count(expired, locale: lang),
                solid: expired > 0,
              ),
              card(
                BrandAccent.orange,
                Icons.hourglass_bottom_outlined,
                l10n.nearExpirySoonBatches,
                Money.count(totals?.nearExpiryBatches ?? 0, locale: lang),
              ),
              // Only members who may see buying prices get values.
              if (totals?.expiredValue case final value?)
                card(
                  BrandAccent.red,
                  Icons.currency_rupee,
                  l10n.nearExpiryExpiredValue,
                  Money.format(value, locale: lang),
                ),
              if (totals?.nearExpiryValue case final value?)
                card(
                  BrandAccent.orange,
                  Icons.currency_rupee,
                  l10n.nearExpirySoonValue,
                  Money.format(value, locale: lang),
                ),
            ],
          ),
          const SizedBox(height: 16),
          _Caption(l10n.nearExpiryHelp(report.days ?? 0)),
          if (rows.isEmpty) EmptyView(message: l10n.nearExpiryEmpty, icon: Icons.layers_outlined),
          for (final row in rows)
            _NearExpiryTile(
              row: row,
              showGodown: query.godownId == null,
              onTap: canOpen
                  ? () => pushPage<void>(
                      context,
                      MovementsScreen(
                        godownId: row.godownId,
                        productId: row.productId,
                        productLabel:
                            '${row.productName ?? row.sku ?? ''} · ${l10n.stockBatchShown(row.batchNumber ?? '')}',
                        batchId: row.batchId,
                      ),
                    )
                  : null,
            ),
        ],
      );
    });
  }
}

class _NearExpiryTile extends StatelessWidget {
  const _NearExpiryTile({required this.row, required this.showGodown, this.onTap});

  final NearExpiryRow row;
  final bool showGodown;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final expired = row.status == NearExpiryRowStatus.expired;
    final days = row.daysToExpiry;
    final quantity = row.quantity.toDecimalOrNull();
    final value = row.value;
    return DashboardRow(
      icon: Icons.layers,
      accent: expired ? BrandAccent.red : BrandAccent.orange,
      title: row.productName ?? row.sku ?? '',
      subtitle: [
        l10n.stockBatchShown(row.batchNumber ?? ''),
        if (LocalDate.tryParse(row.expiryDate) case final expiry?) l10n.batchExpiresOn(expiry.format(locale)),
        if (showGodown) ?row.godownName,
      ].join(' · '),
      badge: StatusChip(
        label: days == null || (expired && days >= 0)
            ? (expired ? l10n.batchExpired : l10n.reportNearExpiryTab)
            : expired
            ? l10n.batchExpiredAgo(-days)
            : l10n.batchExpiresIn(days),
        tone: expired ? StatusTone.danger : StatusTone.warning,
      ),
      trailing: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            if (quantity != null)
              QuantityText(
                quantity,
                row.baseUnit ?? '',
                style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
              ),
            if (value != null) MoneyText(value, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
      onTap: onTap,
    );
  }
}
