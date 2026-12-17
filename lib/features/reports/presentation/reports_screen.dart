import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/aging_amounts.dart';
import '../../../core/api/generated/models/aging_customer_row.dart';
import '../../../core/api/generated/models/unmatched_bank_credit_row.dart';
import '../../../core/api/generated/models/unmatched_claim_row.dart';
import '../../../core/api/generated/models/unmatched_payment_row.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/payment_texts.dart';
import '../../receivables/presentation/invoices_screen.dart';
import '../data/reports_repository.dart';
import 'exports_screen.dart';
import 'report_texts.dart';

/// The receivables reports as of a date (today by default): what customers
/// owe, how late it is by customer, and money not yet matched to invoices.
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
  };

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final canExport = holds(ref, 'EXPORT_CREATE');
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 12, 12, 4),
            child: SegmentedButton<ReportKind>(
              showSelectedIcon: false,
              segments: [for (final r in ReportKind.values) ButtonSegment(value: r, label: Text(reportLabel(l10n, r)))],
              selected: {_report},
              onSelectionChanged: (s) => setState(() => _report = s.first),
            ),
          ),
          ListTile(
            dense: true,
            leading: const Icon(Icons.event_outlined),
            title: Text(_asOf == null ? l10n.reportsAsOfToday : l10n.reportsAsOf(_asOf!.format(locale))),
            trailing: Wrap(
              children: [
                if (_asOf != null)
                  TextButton(onPressed: () => setState(() => _asOf = null), child: Text(l10n.reportsToday)),
                const Icon(Icons.arrow_drop_down),
              ],
            ),
            onTap: _pickDate,
          ),
          const Divider(height: 1),
          Expanded(
            child: RefreshIndicator(
              onRefresh: () async => _refresh(),
              child: switch (_report) {
                ReportKind.summary => _SummaryView(asOf: _asOf),
                ReportKind.aging => _AgingView(asOf: _asOf),
                ReportKind.unmatched => _UnmatchedView(asOf: _asOf),
              },
            ),
          ),
        ],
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

/// Shows [value] once loaded, with the usual loading and error views.
Widget _loaded<T>(AsyncValue<T> value, VoidCallback onRetry, Widget Function(T data) builder) => switch (value) {
  AsyncValue(:final value?) => builder(value),
  AsyncError(:final error) => ErrorView(error: error, onRetry: onRetry),
  _ => const LoadingView(),
};

class _SummaryView extends ConsumerWidget {
  const _SummaryView({required this.asOf});

  final LocalDate? asOf;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return _loaded(
      ref.watch(summaryReportProvider(asOf)),
      () => ref.invalidate(summaryReportProvider(asOf)),
      (summary) => ListView(
        padding: const EdgeInsets.fromLTRB(16, 16, 16, 96),
        children: [
          Row(
            children: [
              Expanded(
                child: _Tile(
                  label: l10n.reportTotalOutstanding,
                  value: MoneyText(summary.totalOutstanding ?? 0, style: theme.textTheme.headlineSmall),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _Tile(
                  label: l10n.reportOverdueAmount,
                  value: MoneyText(
                    summary.overdueAmount ?? 0,
                    style: theme.textTheme.headlineSmall?.copyWith(
                      color: (summary.overdueAmount ?? 0) > 0 ? theme.colorScheme.error : null,
                    ),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _Tile(
                  label: l10n.reportOpenInvoices,
                  value: Text('${summary.openInvoices ?? 0}', style: theme.textTheme.headlineSmall),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _Tile(
                  label: l10n.reportOverdueInvoices,
                  value: Text('${summary.overdueInvoices ?? 0}', style: theme.textTheme.headlineSmall),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: _Tile(
                  label: l10n.reportCustomersOwing,
                  value: Text('${summary.customersOwing ?? 0}', style: theme.textTheme.headlineSmall),
                ),
              ),
            ],
          ),
          const SizedBox(height: 16),
          Text(l10n.reportSummaryHelp, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}

/// A figure with its label underneath.
class _Tile extends StatelessWidget {
  const _Tile({required this.label, required this.value});

  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) => Card(
    margin: EdgeInsets.zero,
    child: Padding(
      padding: const EdgeInsets.all(12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(fit: BoxFit.scaleDown, alignment: Alignment.centerLeft, child: value),
          const SizedBox(height: 4),
          Text(label, style: Theme.of(context).textTheme.bodySmall),
        ],
      ),
    ),
  );
}

/// The non-zero buckets of [a], latest last, as label and amount.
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
      return ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          SectionHeader(l10n.agingAllCustomers),
          for (final (label, amount) in _buckets(l10n, aging.total)) DetailRow(label, MoneyText(amount)),
          DetailRow(l10n.orderTotal, MoneyText(aging.total?.total ?? 0, style: bold)),
          SectionHeader(l10n.featureCustomers),
          if (customers.isEmpty)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(l10n.agingEmpty, style: theme.textTheme.bodySmall),
            ),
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
    return ListTile(
      onTap: onTap,
      title: Text(row.customerName ?? ''),
      subtitle: Text(
        [
          l10n.agingOpenInvoices(row.openInvoices ?? 0),
          for (final (label, amount) in _buckets(l10n, row.amounts))
            if (amount != 0) '$label ${Money.format(amount, locale: locale)}',
        ].join('\n'),
      ),
      isThreeLine: true,
      trailing: MoneyText(
        row.amounts?.total ?? 0,
        style: theme.textTheme.titleSmall?.copyWith(color: late ? theme.colorScheme.error : null),
      ),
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
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
      child: Text(l10n.unmatchedNone, style: theme.textTheme.bodySmall),
    );
    Widget header(String title, int total) => SectionHeader(title, action: MoneyText(total));
    return _loaded(ref.watch(unmatchedReportProvider(asOf)), () => ref.invalidate(unmatchedReportProvider(asOf)), (u) {
      final payments = u.unappliedPayments ?? const <UnmatchedPaymentRow>[];
      final credits = u.unassignedBankCredits ?? const <UnmatchedBankCreditRow>[];
      final claims = u.openClaims ?? const <UnmatchedClaimRow>[];
      return ListView(
        padding: const EdgeInsets.only(bottom: 96),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(l10n.unmatchedHelp, style: theme.textTheme.bodySmall),
          ),
          header(l10n.unmatchedPayments, u.unappliedTotal ?? 0),
          if (payments.isEmpty) none(),
          for (final p in payments)
            ListTile(
              title: Text(p.customerName ?? ''),
              subtitle: Text(
                [
                  [p.number ?? '', sourceLabel(l10n, p.kind), day(p.receivedOn)].join(' · '),
                  l10n.unmatchedUnappliedOf(
                    Money.format(p.unappliedAmount ?? 0, locale: lang),
                    Money.format(p.amount ?? 0, locale: lang),
                  ),
                ].join('\n'),
              ),
              isThreeLine: true,
              trailing: MoneyText(p.unappliedAmount ?? 0),
            ),
          header(l10n.unmatchedBankCredits, u.unassignedTotal ?? 0),
          if (credits.isEmpty) none(),
          for (final c in credits)
            ListTile(
              title: Text(c.reference ?? c.number ?? ''),
              subtitle: Text([c.number ?? '', day(c.txnDate)].join(' · ')),
              trailing: MoneyText(c.amount ?? 0),
            ),
          header(l10n.unmatchedClaims, u.openClaimsTotal ?? 0),
          if (claims.isEmpty) none(),
          for (final c in claims)
            ListTile(
              title: Text(c.customerName ?? ''),
              subtitle: Text([c.number ?? '', methodLabel(l10n, c.method), day(c.paidOn), ?c.reference].join(' · ')),
              trailing: MoneyText(c.amount ?? 0),
            ),
        ],
      );
    });
  }
}
