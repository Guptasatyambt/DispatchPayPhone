import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/allocation_view.dart';
import '../../../core/api/generated/models/cash_receipt_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/data/audit_repository.dart';
import '../../audit/presentation/audit_texts.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/customers_screen.dart';
import '../../receivables/presentation/invoice_detail_screen.dart';
import '../../reports/data/reports_repository.dart';
import '../data/payments_repository.dart';
import 'claims_screen.dart';
import 'money_summary.dart';
import 'payment_form.dart';
import 'payment_texts.dart';
import 'payments_dashboard.dart';

/// Cash receipts, newest first. With only `CASH_RECEIPT_RECORD` a member
/// sees the cash they received themselves.
class CashReceiptsScreen extends ConsumerStatefulWidget {
  const CashReceiptsScreen({super.key});

  @override
  ConsumerState<CashReceiptsScreen> createState() => _CashReceiptsScreenState();
}

class _CashReceiptsScreenState extends ConsumerState<CashReceiptsScreen> {
  String? _status;
  int _generation = 0;

  Future<void> _open(String id) async {
    await pushPage<void>(context, CashReceiptDetailScreen(receiptId: id));
    ref.invalidate(unmatchedReportProvider(null));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _create() async {
    final id = await pushPage<String>(context, const CashReceiptEditorScreen());
    if (id == null || !mounted) return;
    setState(() => _generation++);
    await _open(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(paymentsRepositoryProvider);
    final status = _status;
    return DesignScaffold(
      body: PagedListView<CashReceiptView>(
        key: ValueKey((status, _generation)),
        loader: (next) => repository.cashReceipts(next, status: status),
        emptyMessage: l10n.cashEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: l10n.featureCashReceipts,
          subtitle: l10n.cashListSubtitle,
          showPeriod: false,
          summary: moneySummaryCards(ref, MoneyCards.cash),
          filters: FilterBar(
            pills: FilterPills<String?>(
              options: statusOptions(
                [ReceiptStatus.settled, ReceiptStatus.reversed],
                (s) => receiptState(l10n, s),
                allLabel: l10n.stockAllTypes,
              ),
              selected: status,
              onSelected: (s) => setState(() => _status = s),
            ),
          ),
        ),
        itemBuilder: (context, receipt) => CashRow(receipt: receipt, onTap: () => _open(receipt.id!)),
      ),
      floatingActionButton: holds(ref, 'CASH_RECEIPT_RECORD')
          ? FloatingActionButton.extended(onPressed: _create, icon: const Icon(Icons.add), label: Text(l10n.cashNew))
          : null,
    );
  }
}

/// A cash receipt in a list: customer, number and day, amount and status.
class CashRow extends StatelessWidget {
  const CashRow({super.key, required this.receipt, this.onTap});

  final CashReceiptView receipt;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = receiptState(l10n, receipt.status?.json);
    final (accent, icon) = paymentSourceStyle(PaymentSource.cash);
    return DashboardRow(
      icon: icon,
      accent: accent,
      solidBadge: true,
      title: receipt.customer?.name ?? '',
      subtitle: [receipt.number, LocalDate.tryParse(receipt.receivedOn)?.format(locale)].nonNulls.join(' · '),
      badge: StatusChip(label: state, tone: tone),
      trailing: RowAmount(receipt.amount ?? 0),
      onTap: onTap,
    );
  }
}

/// Records cash the member received from a customer, optionally applying it
/// to open invoices. Pops the new receipt's id.
class CashReceiptEditorScreen extends ConsumerStatefulWidget {
  const CashReceiptEditorScreen({super.key, this.customerId, this.customerName});

  final String? customerId;
  final String? customerName;

  @override
  ConsumerState<CashReceiptEditorScreen> createState() => _CashReceiptEditorScreenState();
}

class _CashReceiptEditorScreenState extends ConsumerState<CashReceiptEditorScreen> {
  late String? _customerId = widget.customerId;
  late String? _customerName = widget.customerName;
  String? _claimId;
  String? _claimLabel;
  LocalDate? _receivedOn;
  final _amount = TextEditingController();
  final _note = TextEditingController();
  final _shares = SharesController();
  final _key = CommandKey();

  bool _busy = false;
  String? _error;
  String? _customerError;
  String? _amountError;

  @override
  void initState() {
    super.initState();
    _amount.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    _shares.dispose();
    super.dispose();
  }

  Future<void> _pickCustomer() async {
    final customer = await showCustomerPicker(context);
    if (customer == null || !mounted) return;
    setState(() {
      if (customer.id != _customerId) {
        _shares.clear();
        _claimId = null;
        _claimLabel = null;
      }
      _customerId = customer.id;
      _customerName = customer.name;
      _customerError = null;
    });
  }

  Future<void> _pickClaim() async {
    final claim = await showClaimPicker(context, customerId: _customerId!, methods: {PaymentMethod.cash});
    if (claim == null || !mounted) return;
    setState(() {
      _claimId = claim.id;
      _claimLabel = claim.number;
      if (_amount.text.isEmpty && claim.amount != null) _amount.text = Money.toInputText(claim.amount!);
    });
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final amount = Money.tryParseRupees(_amount.text);
    setState(() {
      _error = null;
      _customerError = _customerId == null ? l10n.orderCustomerRequired : null;
      _amountError = amount == null || amount <= 0 ? l10n.creditAmountInvalid : null;
    });
    final shares = _shares.validate(l10n, available: amount ?? 0);
    if (_customerError != null || _amountError != null || shares == null) return;
    setState(() => _busy = true);
    try {
      final receipt = await ref
          .read(paymentsRepositoryProvider)
          .recordCash(
            customerId: _customerId!,
            amount: amount!,
            receivedOn: _receivedOn,
            claimId: _claimId,
            shares: shares,
            note: _note.text,
            key: _key,
          );
      _key.reset();
      if (mounted) Navigator.of(context).pop(receipt.id);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() {
        _busy = false;
        _error = errorText(l10n, failure);
        _amountError = failure.fieldMessages['amount'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final error = _error;
    return FormPage(
      error: error,
      title: l10n.cashNew,
      submit: BusyButton(busy: _busy, onPressed: _submit, label: l10n.cashRecord),
      children: [
        InfoBanner(text: l10n.cashHelp, inset: false),
        FormSection(
          children: [
            PickerField(
              label: l10n.orderCustomer,
              text: _customerName ?? l10n.orderChooseCustomer,
              error: _customerError,
              onTap: _busy || widget.customerId != null ? null : _pickCustomer,
            ),
            MoneyField(controller: _amount, label: l10n.orderChargeAmount, error: _amountError, enabled: !_busy),
            DateTile(
              label: l10n.cashReceivedOn,
              date: _receivedOn,
              emptyText: l10n.creditToday,
              enabled: !_busy,
              onChanged: (d) => setState(() => _receivedOn = d),
            ),
            PickerField(
              label: l10n.paymentAnswersClaim,
              text: _claimLabel ?? l10n.paymentNoClaim,
              onTap: _busy || _customerId == null ? null : _pickClaim,
              trailing: _claimId == null
                  ? null
                  : IconButton(
                      icon: const Icon(Icons.clear),
                      tooltip: l10n.paymentNoClaim,
                      onPressed: () => setState(() {
                        _claimId = null;
                        _claimLabel = null;
                      }),
                    ),
            ),
          ],
        ),
        if (holds(ref, 'ALLOCATION_MANAGE'))
          SharesEditor(
            controller: _shares,
            customerId: _customerId,
            available: Money.tryParseRupees(_amount.text),
            enabled: !_busy,
          ),
        FormSection(
          children: [NoteField(controller: _note, enabled: !_busy)],
        ),
      ],
    );
  }
}

/// One cash receipt: who paid, who received it, which invoices it settled,
/// and its reversal. A settled receipt can be reversed with a reason.
class CashReceiptDetailScreen extends ConsumerStatefulWidget {
  const CashReceiptDetailScreen({super.key, required this.receiptId});

  final String receiptId;

  @override
  ConsumerState<CashReceiptDetailScreen> createState() => _CashReceiptDetailScreenState();
}

class _CashReceiptDetailScreenState extends ConsumerState<CashReceiptDetailScreen> {
  final _key = CommandKey();
  bool _busy = false;

  void _reload() => ref.invalidate(cashReceiptProvider(widget.receiptId));

  Future<void> _reverse(CashReceiptView receipt) async {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final reason = await showReasonDialog(
      context,
      title: l10n.cashReverseTitle(receipt.number ?? ''),
      body: l10n.cashReverseBody(Money.format(receipt.amount ?? 0, locale: locale)),
      action: l10n.cashReverse,
      fieldLabel: l10n.payReason,
      destructive: true,
    );
    if (reason == null || !mounted) return;
    setState(() => _busy = true);
    await runCommand(
      context,
      _key,
      () => ref.read(paymentsRepositoryProvider).reverseCash(receipt, reason, _key),
      done: l10n.cashReversed,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final receipt = ref.watch(cashReceiptProvider(widget.receiptId));
    final value = receipt.value;
    final canReverse = value?.status?.json == ReceiptStatus.settled && holds(ref, 'CASH_RECEIPT_REVERSE');
    return Scaffold(
      appBar: AppBar(title: Text(value?.number ?? l10n.featureCashReceipts)),
      body: switch (receipt) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(cashReceiptProvider(widget.receiptId).future),
          child: _CashBody(receipt: value),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: canReverse
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: Align(
                  alignment: AlignmentDirectional.centerEnd,
                  heightFactor: 1,
                  child: OutlinedButton(
                    onPressed: _busy ? null : () => _reverse(value!),
                    child: Text(l10n.cashReverse),
                  ),
                ),
              ),
            )
          : null,
    );
  }
}

class _CashBody extends ConsumerWidget {
  const _CashBody({required this.receipt});

  final CashReceiptView receipt;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = receiptState(l10n, receipt.status?.json);
    final self = ref.watch(businessAccessProvider).value?.membershipId;
    final names = ref.watch(memberNamesProvider).value ?? const {};
    final reversal = receipt.reversal;
    final settled = receipt.status?.json == ReceiptStatus.settled;
    final (accent, icon) = paymentSourceStyle(PaymentSource.cash);
    final receivedOn = LocalDate.tryParse(receipt.receivedOn)?.format(locale);
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: accent,
          icon: icon,
          solidBadge: true,
          title: receipt.customer?.name ?? '',
          meta: [l10n.payMethodCash, receivedOn].nonNulls.join(' · '),
          value: MoneyText(receipt.amount ?? 0),
          status: StatusChip(label: state, tone: tone),
        ),
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            if (receivedOn != null) DetailRow(l10n.cashReceivedOn, Text(receivedOn)),
            DetailRow(
              l10n.cashReceivedBy,
              Text(memberLabel(l10n, receipt.receivedByMembershipId, self: self, names: names)),
            ),
            if (receipt.claimNumber != null) DetailRow(l10n.paymentAnswersClaim, Text(receipt.claimNumber!)),
            if (settled) ...[
              DetailRow(l10n.payApplied, MoneyText(receipt.allocatedAmount ?? 0)),
              DetailRow(l10n.payUnapplied, MoneyText(receipt.unappliedAmount ?? 0)),
            ],
            if (receipt.note != null) DetailRow(l10n.stockNote, Text(receipt.note!)),
            AllocationList(allocations: receipt.allocations ?? const []),
          ],
        ),
        if (reversal != null)
          DetailSection(
            title: l10n.cashReversalTitle,
            children: [
              if (reversal.reason != null) DetailRow(l10n.payReason, Text(reversal.reason!)),
              if (LocalDate.tryParse(reversal.reversedOn) case final on?)
                DetailRow(l10n.payReversedOn, Text(on.format(locale))),
              DetailRow(
                l10n.payReversedBy,
                Text(memberLabel(l10n, reversal.reversedByMembershipId, self: self, names: names)),
              ),
            ],
          ),
        if (receipt.id != null) AuditTimeline(resourceId: receipt.id!, title: receipt.number ?? ''),
      ],
    );
  }
}

/// The invoices a payment was applied to, each opening its invoice.
class AllocationList extends ConsumerWidget {
  const AllocationList({super.key, required this.allocations});

  final List<AllocationView> allocations;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    if (allocations.isEmpty) return const SizedBox.shrink();
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final canOpen = holds(ref, 'INVOICE_READ');
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(l10n.payAppliedTo),
        for (final a in allocations)
          ListTile(
            dense: true,
            leading: const Icon(Icons.request_quote_outlined),
            title: Text(a.invoiceNumber ?? l10n.invoiceOpeningBalance),
            subtitle: Text(
              [
                LocalDate.tryParse(a.allocatedOn)?.format(locale),
                if (a.status == 'REVERSED') l10n.payReversed,
              ].nonNulls.join(' · '),
            ),
            trailing: MoneyText(a.amount ?? 0),
            onTap: canOpen && a.invoiceId != null
                ? () => pushPage<void>(context, InvoiceDetailScreen(invoiceId: a.invoiceId!))
                : null,
          ),
      ],
    );
  }
}
