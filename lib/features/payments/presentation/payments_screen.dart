import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/payment_item_view.dart';
import '../../../core/api/generated/models/settlement_view.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../allocations/presentation/apply_screen.dart';
import '../../master_data/presentation/common.dart';
import '../data/payments_repository.dart';
import 'bank_screen.dart';
import 'cash_receipts_screen.dart';
import 'cheques_screen.dart';
import 'claims_screen.dart';
import 'payment_texts.dart';

/// All money records (cash, cheques, bank credits), newest first. Each shows
/// four separate facts: whether a claim backs it, whether the money is in,
/// whether it settled a payment, and how much is applied to invoices.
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
    if (mounted) setState(() => _generation++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(paymentsRepositoryProvider);
    final source = _source;
    final settlement = _settlement;
    final body = Column(
      children: [
        StatusFilter(
          options: [
            (null, l10n.stockAllTypes),
            for (final s in [PaymentSource.cash, PaymentSource.cheque, PaymentSource.bankCredit])
              (s, sourceLabel(l10n, s)),
          ],
          selected: source,
          onSelected: (s) => setState(() => _source = s),
        ),
        StatusFilter(
          options: [
            (null, l10n.payAnySettlement),
            for (final s in [SettlementStatus.settled, SettlementStatus.unsettled, SettlementStatus.reversed])
              (s, settlementState(l10n, s).$1),
          ],
          selected: settlement,
          onSelected: (s) => setState(() => _settlement = s),
        ),
        const Divider(height: 1),
        Expanded(
          child: PagedListView<PaymentItemView>(
            key: ValueKey((source, settlement, _generation)),
            loader: (next) =>
                repository.payments(next, source: source, settlement: settlement, customerId: widget.customerId),
            emptyMessage: l10n.paymentsEmpty,
            itemBuilder: (context, item) => PaymentTile(item: item, onTap: () => _open(item)),
          ),
        ),
      ],
    );
    if (widget.customerId == null) return Scaffold(body: body);
    return Scaffold(
      appBar: AppBar(title: Text(widget.customerName ?? l10n.featurePayments)),
      body: body,
    );
  }
}

IconData sourceIcon(String? source) => switch (source) {
  PaymentSource.cash => Icons.payments_outlined,
  PaymentSource.cheque => Icons.money_outlined,
  _ => Icons.account_balance_outlined,
};

class PaymentTile extends StatelessWidget {
  const PaymentTile({super.key, required this.item, this.onTap});

  final PaymentItemView item;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final source = item.source?.json;
    return ListTile(
      onTap: onTap,
      leading: Icon(sourceIcon(source)),
      title: Text(item.customer?.name ?? l10n.bankNoCustomer),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            [
              sourceLabel(l10n, source),
              item.number,
              LocalDate.tryParse(item.date)?.format(locale),
            ].nonNulls.join(' · '),
          ),
          const SizedBox(height: 4),
          PaymentFacts(item: item),
        ],
      ),
      trailing: MoneyText(item.amount ?? 0),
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
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              if (value.item case final item?) ...[
                _ItemHeader(item: item),
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: OutlinedButton.icon(
                    onPressed: () => _openRecord(context, item),
                    icon: Icon(sourceIcon(item.source?.json)),
                    label: Text(l10n.payOpenRecord(sourceLabel(l10n, item.source?.json))),
                  ),
                ),
                if ((item.allocatable ?? false) && (item.unappliedAmount ?? 0) > 0)
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                    child: FilledButton.icon(
                      onPressed: () async {
                        await pushPage<void>(context, ApplyMoneyScreen(recordId: recordId));
                        ref.invalidate(paymentProvider(recordId));
                      },
                      icon: const Icon(Icons.call_split_outlined),
                      label: Text(l10n.matchOpen),
                    ),
                  ),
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

class _ItemHeader extends StatelessWidget {
  const _ItemHeader({required this.item});

  final PaymentItemView item;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          title: Text(item.customer?.name ?? l10n.bankNoCustomer, style: theme.textTheme.titleLarge),
          subtitle: Text(sourceLabel(l10n, item.source?.json)),
          trailing: MoneyText(item.amount ?? 0, style: theme.textTheme.titleMedium),
        ),
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: PaymentFacts(item: item),
        ),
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
        SectionHeader(l10n.paySettlementTitle(settlement.number ?? '')),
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
    );
  }
}
