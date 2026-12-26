import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/payment_item_view.dart';
import '../../../core/api/generated/models/settlement_view.dart';
import '../../../core/data/dashboard_period.dart';
import '../../../core/data/dashboards.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../allocations/presentation/apply_screen.dart';
import '../../master_data/presentation/common.dart';
import '../data/payments_repository.dart';
import 'bank_screen.dart';
import 'cash_receipts_screen.dart';
import 'cheques_screen.dart';
import 'payment_texts.dart';
import 'payments_dashboard.dart';

/// All money records (cash, cheques, bank credits), newest first, grouped
/// by day. Each shows four separate facts: whether a claim backs it,
/// whether the money is in, whether it settled a payment, and how much is
/// applied to invoices.
class PaymentsScreen extends ConsumerStatefulWidget {
  const PaymentsScreen({super.key, this.customerId, this.customerName});

  /// Only this customer's money; the screen then has its own app bar.
  final String? customerId;
  final String? customerName;

  @override
  ConsumerState<PaymentsScreen> createState() => _PaymentsScreenState();
}

class _PaymentsScreenState extends ConsumerState<PaymentsScreen> {
  String? _source;
  String? _settlement;
  int _generation = 0;

  Future<void> _open(PaymentItemView item) async {
    await pushPage<void>(context, PaymentDetailScreen(recordId: item.id!));
    ref.invalidate(paymentsDashboardProvider);
    if (mounted) setState(() => _generation++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(paymentsRepositoryProvider);
    final today = ref.watch(todayProvider);
    final source = _source;
    final settlement = _settlement;
    final everyone = widget.customerId == null;

    final header = ListPageHeader(
      title: everyone ? l10n.payListTitle : null,
      subtitle: l10n.payListSubtitle,
      summary: everyone ? _summary(context, ref) : const [],
      filters: _Filters(
        source: source,
        settlement: settlement,
        onSource: (s) => setState(() => _source = s),
        onSettlement: (s) => setState(() => _settlement = s),
      ),
    );

    final body = PagedListView<PaymentItemView>(
      key: ValueKey((source, settlement, _generation)),
      loader: (next) =>
          repository.payments(next, source: source, settlement: settlement, customerId: widget.customerId),
      emptyMessage: l10n.paymentsEmpty,
      separated: false,
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
      header: header,
      sectionOf: (context, item) => relativeDay(context, today, LocalDate.tryParse(item.date), null),
      sectionBuilder: (context, day) => DashboardSectionTitle(day),
      itemBuilder: (context, item) => PaymentRow(item: item, allFacts: true, showDay: false, onTap: () => _open(item)),
    );
    return DesignScaffold(title: everyone ? null : widget.customerName ?? l10n.featurePayments, body: body);
  }
}

/// Received in the period and not yet applied, as on the Payments tab; each
/// only for a member allowed to read it.
List<Widget> _summary(BuildContext context, WidgetRef ref) {
  final access = ref.watch(businessAccessProvider).value;
  if (access == null) return const [];
  final dashboard = ref.watch(paymentsDashboardProvider(ref.watch(dashboardPeriodProvider)));
  final readsPayments = access.has(paymentReadPermission);
  return [
    if (showFigure(dashboard, readsPayments, (d) => d.received)) ReceivedCard(dashboard: dashboard, opensList: false),
    if (showFigure(dashboard, readsPayments, (d) => d.unappliedTotal))
      UnappliedCard(dashboard: dashboard, canOpen: access.canSee(AppFeature.allocations)),
  ];
}

/// Kind of money as pills, and settlement as a menu chip.
class _Filters extends StatelessWidget {
  const _Filters({required this.source, required this.settlement, required this.onSource, required this.onSettlement});

  final String? source;
  final String? settlement;
  final ValueChanged<String?> onSource;
  final ValueChanged<String?> onSettlement;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    String label(String? s) => s == null ? l10n.payAnySettlement : settlementState(l10n, s).$1;
    return FilterBar(
      pills: FilterPills<String?>(
        options: [
          (value: null, label: l10n.stockAllTypes, accent: BrandAccent.navy, icon: Icons.apps),
          for (final s in [PaymentSource.cash, PaymentSource.cheque, PaymentSource.bankCredit])
            (value: s, label: sourceLabel(l10n, s), accent: paymentSourceStyle(s).$1, icon: paymentSourceStyle(s).$2),
        ],
        selected: source,
        onSelected: onSource,
      ),
      menus: [
        FilterMenuChip<String>(
          label: l10n.payFactSettlement,
          options: const [null, SettlementStatus.settled, SettlementStatus.unsettled, SettlementStatus.reversed],
          optionLabel: label,
          selected: settlement,
          onSelected: onSettlement,
        ),
      ],
    );
  }
}

/// The four facts about a money record, each as its own chip.
class PaymentFacts extends StatelessWidget {
  const PaymentFacts({super.key, required this.item});

  final PaymentItemView item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final facts = [
      evidenceState(l10n, item.evidenceStatus?.json),
      captureState(l10n, item.captureStatus?.json),
      settlementState(l10n, item.settlementStatus?.json),
      allocationState(l10n, item.allocationStatus?.json),
    ];
    return Wrap(
      spacing: 4,
      runSpacing: 4,
      children: [for (final (label, tone) in facts) StatusChip(label: label, tone: tone)],
    );
  }
}

/// One money record with every payment it settled and where that money
/// went; opens the cash receipt, cheque or bank credit itself.
class PaymentDetailScreen extends ConsumerWidget {
  const PaymentDetailScreen({super.key, required this.recordId});

  /// The cash receipt, cheque or bank credit.
  final String recordId;

  void _openRecord(BuildContext context, PaymentItemView item) {
    final id = item.id!;
    pushPage<void>(context, switch (item.source?.json) {
      PaymentSource.cash => CashReceiptDetailScreen(receiptId: id),
      PaymentSource.cheque => ChequeDetailScreen(chequeId: id),
      _ => BankCreditDetailScreen(creditId: id),
    });
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final payment = ref.watch(paymentProvider(recordId));
    final item = payment.value?.item;
    return Scaffold(
      appBar: AppBar(title: Text(item?.number ?? l10n.featurePayments)),
      body: switch (payment) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(paymentProvider(recordId).future),
          child: ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
            children: [
              if (value.item case final item?) ...[
                _Hero(item: item),
                const SizedBox(height: 12),
                FactGrid(facts: _facts(l10n, item)),
                DashboardSectionTitle(l10n.payDetailsTitle),
                _Details(item: item),
                const SizedBox(height: 16),
                OutlinedButton.icon(
                  onPressed: () => _openRecord(context, item),
                  icon: Icon(paymentSourceStyle(item.source?.json).$2),
                  label: Text(l10n.payOpenRecord(sourceLabel(l10n, item.source?.json))),
                ),
                if ((item.allocatable ?? false) && (item.unappliedAmount ?? 0) > 0) ...[
                  const SizedBox(height: 8),
                  FilledButton.icon(
                    onPressed: () async {
                      await pushPage<void>(context, ApplyMoneyScreen(recordId: recordId));
                      ref.invalidate(paymentProvider(recordId));
                    },
                    icon: const Icon(Icons.call_split_outlined),
                    label: Text(l10n.matchOpen),
                  ),
                ],
              ],
              for (final s in value.settlements ?? const <SettlementView>[]) _Settlement(settlement: s),
            ],
          ),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(paymentProvider(recordId))),
        _ => const LoadingView(),
      },
    );
  }
}

/// The record at a glance: kind, customer, amount and where it stands.
class _Hero extends StatelessWidget {
  const _Hero({required this.item});

  final PaymentItemView item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final source = item.source?.json;
    final (accent, icon) = paymentSourceStyle(source);
    final (status, tone) = paymentStatus(l10n, item);
    return HeroCard(
      accent: accent,
      icon: icon,
      solidBadge: source != PaymentSource.cheque,
      title: item.customer?.name ?? l10n.bankNoCustomer,
      meta: [sourceLabel(l10n, source), LocalDate.tryParse(item.date)?.format(locale)].nonNulls.join(' · '),
      value: MoneyText(item.amount ?? 0),
      status: StatusChip(label: status, tone: tone),
    );
  }
}

/// The four facts, each on its own small card.
List<Fact> _facts(AppLocalizations l10n, PaymentItemView item) {
  Fact fact(String label, IconData icon, BrandAccent accent, (String, StatusTone) state) =>
      (label: label, icon: icon, accent: accent, state: state.$1, tone: state.$2);
  return [
    fact(l10n.payFactClaim, Icons.receipt_long, BrandAccent.purple, evidenceState(l10n, item.evidenceStatus?.json)),
    fact(l10n.payFactMoney, Icons.savings, BrandAccent.green, captureState(l10n, item.captureStatus?.json)),
    fact(l10n.payFactSettlement, Icons.task_alt, BrandAccent.blue, settlementState(l10n, item.settlementStatus?.json)),
    fact(l10n.payFactApplied, Icons.call_split, BrandAccent.orange, allocationState(l10n, item.allocationStatus?.json)),
  ];
}

class _Details extends StatelessWidget {
  const _Details({required this.item});

  final PaymentItemView item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return DetailPanel(
      children: [
        if (LocalDate.tryParse(item.date)?.format(locale) case final d?) DetailRow(l10n.cashReceivedOn, Text(d)),
        if (item.reference != null) DetailRow(l10n.claimReference, SelectableText(item.reference!)),
        if (item.claimNumber != null) DetailRow(l10n.paymentAnswersClaim, Text(item.claimNumber!)),
        DetailRow(l10n.payApplied, MoneyText(item.allocatedAmount ?? 0)),
        DetailRow(l10n.payUnapplied, MoneyText(item.unappliedAmount ?? 0)),
      ],
    );
  }
}

class _Settlement extends StatelessWidget {
  const _Settlement({required this.settlement});

  final SettlementView settlement;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = settlementState(l10n, settlement.status?.json);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        DashboardSectionTitle(l10n.paySettlementTitle(settlement.number ?? '')),
        DetailPanel(
          children: [
            DetailRow(
              l10n.payStatus,
              Align(
                alignment: Alignment.centerLeft,
                child: StatusChip(label: state, tone: tone),
              ),
            ),
            if (LocalDate.tryParse(settlement.receivedOn)?.format(locale) case final d?)
              DetailRow(l10n.cashReceivedOn, Text(d)),
            DetailRow(l10n.payApplied, MoneyText(settlement.allocatedAmount ?? 0)),
            AllocationList(allocations: settlement.allocations ?? const []),
          ],
        ),
      ],
    );
  }
}
