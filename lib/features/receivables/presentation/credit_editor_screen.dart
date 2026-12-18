import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/design.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/customers_screen.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../payments/presentation/payment_form.dart';
import '../data/receivables_repository.dart';
import 'invoices_screen.dart';
import 'receivable_texts.dart';

/// What the editor made: the new credit's id and number.
typedef CreditCreated = ({String id, String number});

/// Writes a credit note (against an invoice or on account, optionally for a
/// return) or an adjustment of an invoice. Both wait for approval. Pops a
/// [CreditCreated] once saved.
class CreditEditorScreen extends ConsumerStatefulWidget {
  const CreditEditorScreen({
    super.key,
    required this.kind,
    this.customerId,
    this.customerName,
    this.invoiceId,
    this.invoiceLabel,
    this.returnId,
    this.returnLabel,
  });

  final CreditKind kind;

  /// Fixed when given, e.g. from an invoice or a return.
  final String? customerId;
  final String? customerName;

  /// The invoice to start with; fixed when started from an invoice.
  final String? invoiceId;
  final String? invoiceLabel;

  /// Credit notes only: the return the credit is for.
  final String? returnId;
  final String? returnLabel;

  @override
  ConsumerState<CreditEditorScreen> createState() => _CreditEditorScreenState();
}

class _CreditEditorScreenState extends ConsumerState<CreditEditorScreen> {
  late String? _customerId = widget.customerId;
  late String? _customerName = widget.customerName;
  late String? _invoiceId = widget.invoiceId;
  late String? _invoiceLabel = widget.invoiceLabel;
  String? _type;
  LocalDate? _date;
  final _amount = TextEditingController();
  final _note = TextEditingController();
  final _key = CommandKey();

  bool _busy = false;
  String? _error;
  String? _customerError;
  String? _invoiceError;
  String? _typeError;
  String? _amountError;
  String? _noteError;

  bool get _adjusting => widget.kind == CreditKind.adjustment;

  /// Customer and invoice come from where the editor was opened.
  bool get _fixedInvoice => widget.invoiceId != null;
  bool get _fixedCustomer => widget.customerId != null;

  /// The type whose note is required.
  String get _typeNeedingNote => _adjusting ? AdjustmentType.writeOff : CreditNoteReason.other;

  @override
  void dispose() {
    _amount.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickCustomer() async {
    final customer = await showCustomerPicker(context);
    if (customer == null || !mounted) return;
    setState(() {
      if (customer.id != _customerId) {
        _invoiceId = null;
        _invoiceLabel = null;
      }
      _customerId = customer.id;
      _customerName = customer.name;
      _customerError = null;
    });
  }

  Future<void> _pickInvoice() async {
    final l10n = context.l10n;
    if (_customerId == null) {
      setState(() => _customerError = l10n.orderCustomerRequired);
      return;
    }
    final invoice = await showInvoicePicker(context, customerId: _customerId!);
    if (invoice == null || !mounted) return;
    setState(() {
      _invoiceId = invoice.id;
      _invoiceLabel = invoiceTitle(l10n, invoice.number, invoice.kind?.json);
      _invoiceError = null;
    });
  }

  /// The amount in paise, or null after marking what is missing.
  int? _validate(AppLocalizations l10n) {
    final amount = Money.tryParseRupees(_amount.text);
    setState(() {
      _customerError = _customerId == null ? l10n.orderCustomerRequired : null;
      _invoiceError = _adjusting && _invoiceId == null ? l10n.invoiceChooseRequired : null;
      _typeError = _type == null ? l10n.stockReasonRequired : null;
      _amountError = amount == null || amount <= 0 ? l10n.creditAmountInvalid : null;
      _noteError = _type == _typeNeedingNote && _note.text.trim().isEmpty ? l10n.stockNoteRequired : null;
    });
    final ok = [_customerError, _invoiceError, _typeError, _amountError, _noteError].every((e) => e == null);
    return ok ? amount : null;
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    setState(() => _error = null);
    final amount = _validate(l10n);
    if (amount == null) return;
    setState(() => _busy = true);
    final repository = ref.read(receivablesRepositoryProvider);
    try {
      final created = _adjusting
          ? await repository.createAdjustment(
              invoiceId: _invoiceId!,
              type: _type!,
              amount: amount,
              date: _date,
              note: _note.text,
              key: _key,
            )
          : await repository.createCreditNote(
              customerId: _customerId!,
              invoiceId: _invoiceId,
              returnId: widget.returnId,
              reason: _type!,
              amount: amount,
              date: _date,
              note: _note.text,
              key: _key,
            );
      _key.reset();
      if (mounted) Navigator.of(context).pop((id: created.id!, number: created.number ?? ''));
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
    final returnLabel = widget.returnLabel;
    return FormPage(
      error: error,
      title: _adjusting ? l10n.adjustmentNew : l10n.creditNoteNew,
      submit: BusyButton(busy: _busy, onPressed: _submit, label: l10n.commonSave),
      children: [
        InfoBanner(inset: false, text: _adjusting ? l10n.adjustmentHelp : l10n.creditNoteHelp),
        FormSection(
          children: [
            if (returnLabel != null)
              FormLine(
                icon: Icons.assignment_return_outlined,
                accent: BrandAccent.orange,
                title: l10n.creditForReturn(returnLabel),
              ),
            PickerField(
              label: l10n.orderCustomer,
              text: _customerName ?? l10n.orderChooseCustomer,
              error: _customerError,
              onTap: _busy || _fixedCustomer ? null : _pickCustomer,
            ),
            PickerField(
              label: l10n.creditInvoice,
              text: _invoiceLabel ?? (_adjusting ? l10n.invoiceChoose : l10n.creditOnAccount),
              error: _invoiceError,
              onTap: _busy || _fixedInvoice ? null : _pickInvoice,
              trailing: !_fixedInvoice && !_adjusting && _invoiceId != null
                  ? IconButton(
                      icon: const Icon(Icons.clear),
                      tooltip: l10n.creditOnAccount,
                      onPressed: () => setState(() {
                        _invoiceId = null;
                        _invoiceLabel = null;
                      }),
                    )
                  : null,
            ),
          ],
        ),
        FormSection(
          children: [
            DropdownButtonFormField<String>(
              initialValue: _type,
              isExpanded: true,
              decoration: InputDecoration(
                labelText: _adjusting ? l10n.creditType : l10n.stockReason,
                errorText: _typeError,
              ),
              items: [
                for (final t in _adjusting ? AdjustmentType.all : CreditNoteReason.all)
                  DropdownMenuItem(
                    value: t,
                    child: Text(_adjusting ? adjustmentTypeLabel(l10n, t) : creditNoteReasonLabel(l10n, t)),
                  ),
              ],
              onChanged: _busy
                  ? null
                  : (t) => setState(() {
                      _type = t;
                      _typeError = null;
                    }),
            ),
            MoneyField(controller: _amount, label: l10n.orderChargeAmount, error: _amountError, enabled: !_busy),
            DateTile(
              label: l10n.creditDate,
              date: _date,
              emptyText: l10n.creditToday,
              enabled: !_busy,
              onChanged: (d) => setState(() => _date = d),
            ),
            NoteField(
              controller: _note,
              enabled: !_busy,
              label: _type == _typeNeedingNote ? (_adjusting ? l10n.adjustmentNoteNeeded : l10n.stockNoteNeeded) : null,
              error: _noteError,
            ),
          ],
        ),
      ],
    );
  }
}
