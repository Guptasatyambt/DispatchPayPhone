import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/cheque_receipt_view.dart';
import '../../../core/api/generated/models/cheque_return_view.dart';
import '../../../core/api/generated/models/clearance_view.dart';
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
import '../../reports/data/reports_repository.dart';
import '../data/payments_repository.dart';
import 'cash_receipts_screen.dart';
import 'claims_screen.dart';
import 'money_summary.dart';
import 'payment_form.dart';
import 'payment_texts.dart';
import 'payments_dashboard.dart';

/// Cheques, newest first; pending ones by default. A cheque counts toward
/// what the customer owes only once cleared.
class ChequesScreen extends ConsumerStatefulWidget {
  const ChequesScreen({super.key});

  @override
  ConsumerState<ChequesScreen> createState() => _ChequesScreenState();
}

class _ChequesScreenState extends ConsumerState<ChequesScreen> {
  String? _status = ChequeStatus.pending;
  int _generation = 0;

  Future<void> _open(String id) async {
    await pushPage<void>(context, ChequeDetailScreen(chequeId: id));
    ref.invalidate(unmatchedReportProvider(null));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _create() async {
    final id = await pushPage<String>(context, const ChequeEditorScreen());
    if (id == null || !mounted) return;
    setState(() => _status = ChequeStatus.pending);
    await _open(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(paymentsRepositoryProvider);
    final status = _status;
    return DesignScaffold(
      body: PagedListView<ChequeReceiptView>(
        key: ValueKey((status, _generation)),
        loader: (next) => repository.cheques(next, status: status),
        emptyMessage: l10n.chequesEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: l10n.featureCheques,
          subtitle: l10n.chequeListSubtitle,
          showPeriod: false,
          summary: moneySummaryCards(ref, MoneyCards.cheques),
          filters: FilterBar(
            pills: FilterPills<String?>(
              options: statusOptions(
                [ChequeStatus.pending, ChequeStatus.cleared, ChequeStatus.returned],
                (s) => chequeState(l10n, s),
                allLabel: l10n.stockAllTypes,
                allFirst: false,
              ),
              selected: status,
              onSelected: (s) => setState(() => _status = s),
            ),
          ),
        ),
        itemBuilder: (context, cheque) => ChequeRow(cheque: cheque, onTap: () => _open(cheque.id!)),
      ),
      floatingActionButton: holds(ref, 'CHEQUE_MANAGE')
          ? FloatingActionButton.extended(onPressed: _create, icon: const Icon(Icons.add), label: Text(l10n.chequeNew))
          : null,
    );
  }
}

/// A cheque in a list: customer, cheque number, bank and date, amount and
/// status; "Stale" when it is too old for the bank.
class ChequeRow extends StatelessWidget {
  const ChequeRow({super.key, required this.cheque, this.onTap});

  final ChequeReceiptView cheque;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = chequeState(l10n, cheque.status?.json);
    final (accent, icon) = paymentSourceStyle(PaymentSource.cheque);
    return DashboardRow(
      icon: icon,
      accent: accent,
      title: cheque.customer?.name ?? '',
      subtitle: [
        l10n.chequeNumberShort(cheque.chequeNumber ?? ''),
        cheque.bankName,
        LocalDate.tryParse(cheque.chequeDate)?.format(locale),
      ].nonNulls.join(' · '),
      badge: Wrap(
        spacing: 4,
        runSpacing: 4,
        children: [
          StatusChip(label: state, tone: tone),
          if (cheque.stale ?? false) StatusChip(label: l10n.chequeStale, tone: StatusTone.warning),
        ],
      ),
      trailing: RowAmount(cheque.amount ?? 0),
      onTap: onTap,
    );
  }
}

/// Records a cheque the member received; it waits as pending until the bank
/// clears it. Pops the new cheque's id.
class ChequeEditorScreen extends ConsumerStatefulWidget {
  const ChequeEditorScreen({super.key, this.customerId, this.customerName});

  final String? customerId;
  final String? customerName;

  @override
  ConsumerState<ChequeEditorScreen> createState() => _ChequeEditorScreenState();
}

class _ChequeEditorScreenState extends ConsumerState<ChequeEditorScreen> {
  late String? _customerId = widget.customerId;
  late String? _customerName = widget.customerName;
  String? _claimId;
  String? _claimLabel;
  LocalDate? _chequeDate;
  LocalDate? _receivedOn;
  final _amount = TextEditingController();
  final _number = TextEditingController();
  final _bank = TextEditingController();
  final _branch = TextEditingController();
  final _note = TextEditingController();
  final _key = CommandKey();

  bool _busy = false;
  String? _error;
  String? _customerError;
  String? _amountError;
  String? _numberError;
  String? _dateError;

  @override
  void dispose() {
    for (final c in [_amount, _number, _bank, _branch, _note]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickCustomer() async {
    final customer = await showCustomerPicker(context);
    if (customer == null || !mounted) return;
    setState(() {
      if (customer.id != _customerId) {
        _claimId = null;
        _claimLabel = null;
      }
      _customerId = customer.id;
      _customerName = customer.name;
      _customerError = null;
    });
  }

  Future<void> _pickClaim() async {
    final claim = await showClaimPicker(context, customerId: _customerId!, methods: {PaymentMethod.cheque});
    if (claim == null || !mounted) return;
    setState(() {
      _claimId = claim.id;
      _claimLabel = claim.number;
      if (_amount.text.isEmpty && claim.amount != null) _amount.text = Money.toInputText(claim.amount!);
      if (_number.text.isEmpty && claim.reference != null) _number.text = claim.reference!;
    });
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final amount = Money.tryParseRupees(_amount.text);
    setState(() {
      _error = null;
      _customerError = _customerId == null ? l10n.orderCustomerRequired : null;
      _amountError = amount == null || amount <= 0 ? l10n.creditAmountInvalid : null;
      _numberError = RegExp(r'^\d{6}$').hasMatch(_number.text.trim()) ? null : l10n.chequeNumberInvalid;
      _dateError = _chequeDate == null ? l10n.chequeDateRequired : null;
    });
    if ([_customerError, _amountError, _numberError, _dateError].any((e) => e != null)) return;
    setState(() => _busy = true);
    try {
      final cheque = await ref
          .read(paymentsRepositoryProvider)
          .recordCheque(
            customerId: _customerId!,
            amount: amount!,
            chequeNumber: _number.text,
            chequeDate: _chequeDate!,
            bankName: _bank.text,
            branch: _branch.text,
            receivedOn: _receivedOn,
            claimId: _claimId,
            note: _note.text,
            key: _key,
          );
      _key.reset();
      if (mounted) Navigator.of(context).pop(cheque.id);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() {
        _busy = false;
        _error = errorText(l10n, failure);
        _numberError = failure.fieldMessages['chequeNumber'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final error = _error;
    return FormPage(
      error: error,
      title: l10n.chequeNew,
      submit: BusyButton(busy: _busy, onPressed: _submit, label: l10n.chequeRecord),
      children: [
        InfoBanner(text: l10n.chequeHelp, inset: false),
        FormSection(
          children: [
            PickerField(
              label: l10n.orderCustomer,
              text: _customerName ?? l10n.orderChooseCustomer,
              error: _customerError,
              onTap: _busy || widget.customerId != null ? null : _pickCustomer,
            ),
            MoneyField(controller: _amount, label: l10n.orderChargeAmount, error: _amountError, enabled: !_busy),
            PickerField(
              label: l10n.paymentAnswersClaim,
              text: _claimLabel ?? l10n.paymentNoClaim,
              onTap: _busy || _customerId == null ? null : _pickClaim,
            ),
          ],
        ),
        FormSection(
          title: l10n.chequeDetailsTitle,
          children: [
            TextField(
              controller: _number,
              enabled: !_busy,
              keyboardType: TextInputType.number,
              maxLength: 6,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(labelText: l10n.chequeNumber, errorText: _numberError),
            ),
            DateTile(
              label: l10n.chequeDate,
              date: _chequeDate,
              emptyText: l10n.chequeDateChoose,
              error: _dateError,
              enabled: !_busy,
              onChanged: (d) => setState(() {
                _chequeDate = d;
                _dateError = null;
              }),
            ),
            TextField(
              controller: _bank,
              enabled: !_busy,
              maxLength: 100,
              decoration: InputDecoration(labelText: l10n.chequeBank),
            ),
            TextField(
              controller: _branch,
              enabled: !_busy,
              maxLength: 100,
              decoration: InputDecoration(labelText: l10n.chequeBranch),
            ),
            DateTile(
              label: l10n.cashReceivedOn,
              date: _receivedOn,
              emptyText: l10n.creditToday,
              enabled: !_busy,
              onChanged: (d) => setState(() => _receivedOn = d),
            ),
          ],
        ),
        FormSection(
          children: [NoteField(controller: _note, enabled: !_busy)],
        ),
      ],
    );
  }
}

/// One cheque: its details, each time it was presented, cleared or came
/// back, and what it settled. Members with `CHEQUE_MANAGE` clear it, record
/// it as returned, or present it again.
class ChequeDetailScreen extends ConsumerStatefulWidget {
  const ChequeDetailScreen({super.key, required this.chequeId});

  final String chequeId;

  @override
  ConsumerState<ChequeDetailScreen> createState() => _ChequeDetailScreenState();
}

class _ChequeDetailScreenState extends ConsumerState<ChequeDetailScreen> {
  final _key = CommandKey();
  bool _busy = false;

  void _reload() => ref.invalidate(chequeProvider(widget.chequeId));

  Future<void> _clear(ChequeReceiptView cheque) async {
    final cleared = await pushPage<bool>(context, ChequeClearScreen(cheque: cheque));
    if (cleared ?? false) _reload();
  }

  Future<void> _return(ChequeReceiptView cheque) async {
    final l10n = context.l10n;
    final cleared = cheque.status?.json == ChequeStatus.cleared;
    final reason = await showReasonDialog(
      context,
      title: l10n.chequeReturnTitle,
      body: cleared ? l10n.chequeReturnClearedBody : l10n.chequeReturnBody,
      action: l10n.chequeReturn,
      fieldLabel: l10n.payReason,
      destructive: true,
    );
    if (reason == null || !mounted) return;
    setState(() => _busy = true);
    await runCommand(
      context,
      _key,
      () => ref.read(paymentsRepositoryProvider).returnCheque(cheque, reason: reason, key: _key),
      done: l10n.chequeReturned,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    _reload();
  }

  Future<void> _represent(ChequeReceiptView cheque) async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    await runCommand(
      context,
      _key,
      () => ref.read(paymentsRepositoryProvider).representCheque(cheque, _key),
      done: l10n.chequeRepresented,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final cheque = ref.watch(chequeProvider(widget.chequeId));
    final value = cheque.value;
    final status = value?.status?.json;
    final canManage = holds(ref, 'CHEQUE_MANAGE');
    final actions = <Widget>[
      if (canManage && (status == ChequeStatus.pending || status == ChequeStatus.cleared))
        OutlinedButton(onPressed: _busy ? null : () => _return(value!), child: Text(l10n.chequeReturn)),
      if (canManage && status == ChequeStatus.pending)
        FilledButton(onPressed: _busy ? null : () => _clear(value!), child: Text(l10n.chequeClear)),
      if (canManage && status == ChequeStatus.returned)
        FilledButton(onPressed: _busy ? null : () => _represent(value!), child: Text(l10n.chequeRepresent)),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(value?.number ?? l10n.featureCheques)),
      body: switch (cheque) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(chequeProvider(widget.chequeId).future),
          child: _ChequeBody(cheque: value),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: actions.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: Wrap(alignment: WrapAlignment.end, spacing: 8, children: actions),
              ),
            ),
    );
  }
}

class _ChequeBody extends ConsumerWidget {
  const _ChequeBody({required this.cheque});

  final ChequeReceiptView cheque;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = chequeState(l10n, cheque.status?.json);
    final self = ref.watch(businessAccessProvider).value?.membershipId;
    final names = ref.watch(memberNamesProvider).value ?? const {};
    String who(String? id) => memberLabel(l10n, id, self: self, names: names);
    String? day(String? date) => LocalDate.tryParse(date)?.format(locale);
    final (accent, icon) = paymentSourceStyle(PaymentSource.cheque);
    final notes = [
      if (cheque.status?.json == ChequeStatus.pending) l10n.chequePendingNote,
      if (cheque.postDated ?? false) l10n.chequePostDated,
      if (cheque.stale ?? false) l10n.chequeStaleNote,
    ];
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: accent,
          icon: icon,
          title: cheque.customer?.name ?? '',
          meta: [
            l10n.chequeNumberShort(cheque.chequeNumber ?? ''),
            cheque.bankName,
            day(cheque.chequeDate),
          ].nonNulls.join(' · '),
          value: MoneyText(cheque.amount ?? 0),
          status: StatusChip(label: state, tone: tone),
        ),
        for (final note in notes) ...[const SizedBox(height: 8), InfoBanner(text: note, inset: false)],
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            if (day(cheque.chequeDate) case final d?) DetailRow(l10n.chequeDate, Text(d)),
            if (cheque.bankName != null)
              DetailRow(l10n.chequeBank, Text([cheque.bankName, cheque.branch].nonNulls.join(', '))),
            if (day(cheque.receivedOn) case final d?) DetailRow(l10n.cashReceivedOn, Text(d)),
            DetailRow(l10n.cashReceivedBy, Text(who(cheque.receivedByMembershipId))),
            if ((cheque.presentation ?? 1) > 1) DetailRow(l10n.chequePresentation, Text('${cheque.presentation}')),
            if (cheque.claimNumber != null) DetailRow(l10n.paymentAnswersClaim, Text(cheque.claimNumber!)),
            if (cheque.status?.json == ChequeStatus.cleared) ...[
              DetailRow(l10n.payApplied, MoneyText(cheque.allocatedAmount ?? 0)),
              DetailRow(l10n.payUnapplied, MoneyText(cheque.unappliedAmount ?? 0)),
            ],
            if (cheque.note != null) DetailRow(l10n.stockNote, Text(cheque.note!)),
          ],
        ),
        for (final ClearanceView c in cheque.clearances ?? const [])
          DetailSection(
            title: l10n.chequeClearanceTitle(c.presentation ?? 1),
            children: [
              if (day(c.clearedOn) case final d?) DetailRow(l10n.chequeClearedOn, Text(d)),
              if (c.bankReference != null) DetailRow(l10n.chequeBankReference, SelectableText(c.bankReference!)),
              DetailRow(l10n.chequeClearedBy, Text(who(c.clearedByMembershipId))),
              DetailRow(
                l10n.payStatus,
                Align(
                  alignment: Alignment.centerLeft,
                  child: StatusChip(
                    label: settlementState(l10n, c.paymentStatus?.json).$1,
                    tone: settlementState(l10n, c.paymentStatus?.json).$2,
                  ),
                ),
              ),
              AllocationList(allocations: c.allocations ?? const []),
            ],
          ),
        for (final ChequeReturnView r in cheque.returns ?? const [])
          DetailSection(
            title: l10n.chequeReturnedTitle(r.presentation ?? 1),
            children: [
              if (day(r.returnedOn) case final d?) DetailRow(l10n.chequeReturnedOn, Text(d)),
              if (r.reason != null) DetailRow(l10n.payReason, Text(r.reason!)),
              DetailRow(l10n.payReversedBy, Text(who(r.returnedByMembershipId))),
            ],
          ),
        if (cheque.id != null) AuditTimeline(resourceId: cheque.id!, title: cheque.number ?? ''),
      ],
    );
  }
}

/// Clears a pending cheque with the bank's reference, optionally applying it
/// to open invoices. Pops true once cleared.
class ChequeClearScreen extends ConsumerStatefulWidget {
  const ChequeClearScreen({super.key, required this.cheque});

  final ChequeReceiptView cheque;

  @override
  ConsumerState<ChequeClearScreen> createState() => _ChequeClearScreenState();
}

class _ChequeClearScreenState extends ConsumerState<ChequeClearScreen> {
  final _reference = TextEditingController();
  final _shares = SharesController();
  final _key = CommandKey();
  LocalDate? _clearedOn;
  bool _busy = false;
  String? _error;
  String? _referenceError;

  @override
  void dispose() {
    _reference.dispose();
    _shares.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final amount = widget.cheque.amount ?? 0;
    setState(() {
      _error = null;
      _referenceError = _reference.text.trim().isEmpty ? l10n.chequeReferenceRequired : null;
    });
    final shares = _shares.validate(l10n, available: amount);
    if (_referenceError != null || shares == null) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(paymentsRepositoryProvider)
          .clearCheque(widget.cheque, bankReference: _reference.text, clearedOn: _clearedOn, shares: shares, key: _key);
      _key.reset();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.chequeCleared)));
      Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = errorText(l10n, error);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final cheque = widget.cheque;
    final error = _error;
    return FormPage(
      error: error,
      title: l10n.chequeClear,
      submit: BusyButton(busy: _busy, onPressed: _submit, label: l10n.chequeClear),
      children: [
        InfoBanner(
          inset: false,
          text: l10n.chequeClearHelp(
            cheque.customer?.name ?? '',
            Money.format(cheque.amount ?? 0, locale: locale),
            cheque.chequeNumber ?? '',
          ),
        ),
        FormSection(
          children: [
            TextField(
              controller: _reference,
              enabled: !_busy,
              maxLength: 64,
              decoration: InputDecoration(labelText: l10n.chequeBankReference, errorText: _referenceError),
            ),
            DateTile(
              label: l10n.chequeClearedOn,
              date: _clearedOn,
              emptyText: l10n.creditToday,
              enabled: !_busy,
              onChanged: (d) => setState(() => _clearedOn = d),
            ),
          ],
        ),
        if (holds(ref, 'ALLOCATION_MANAGE'))
          SharesEditor(controller: _shares, customerId: cheque.customer?.id, available: cheque.amount, enabled: !_busy),
      ],
    );
  }
}
