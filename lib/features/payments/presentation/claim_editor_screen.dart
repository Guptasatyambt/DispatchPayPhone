import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/customers_screen.dart';
import '../../receivables/presentation/invoices_screen.dart';
import '../../receivables/presentation/receivable_texts.dart';
import '../data/payments_repository.dart';
import 'claims_screen.dart';
import 'payment_form.dart';
import 'payment_texts.dart';

/// Writes down what a customer says they paid. Pops the new claim's id.
class ClaimEditorScreen extends ConsumerStatefulWidget {
  const ClaimEditorScreen({super.key, this.customerId, this.customerName});

  final String? customerId;
  final String? customerName;

  @override
  ConsumerState<ClaimEditorScreen> createState() => _ClaimEditorScreenState();
}

class _ClaimEditorScreenState extends ConsumerState<ClaimEditorScreen> {
  late String? _customerId = widget.customerId;
  late String? _customerName = widget.customerName;
  String _method = PaymentMethod.upi;
  LocalDate? _paidOn;
  final _invoices = <(String, String)>[];
  final _amount = TextEditingController();
  final _reference = TextEditingController();
  final _note = TextEditingController();
  final _key = CommandKey();

  bool _busy = false;
  String? _error;
  String? _customerError;
  String? _amountError;
  String? _referenceError;

  @override
  void dispose() {
    _amount.dispose();
    _reference.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _pickCustomer() async {
    final customer = await showCustomerPicker(context);
    if (customer == null || !mounted) return;
    setState(() {
      if (customer.id != _customerId) _invoices.clear();
      _customerId = customer.id;
      _customerName = customer.name;
      _customerError = null;
    });
  }

  Future<void> _addInvoice() async {
    final l10n = context.l10n;
    final invoice = await showInvoicePicker(context, customerId: _customerId!);
    if (invoice == null || !mounted || _invoices.any((i) => i.$1 == invoice.id)) return;
    setState(() => _invoices.add((invoice.id!, invoiceTitle(l10n, invoice.number, invoice.kind?.json))));
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final amount = Money.tryParseRupees(_amount.text);
    final needsReference = PaymentMethod.needsReference.contains(_method);
    setState(() {
      _error = null;
      _customerError = _customerId == null ? l10n.orderCustomerRequired : null;
      _amountError = amount == null || amount <= 0 ? l10n.creditAmountInvalid : null;
      _referenceError = needsReference && _reference.text.trim().isEmpty ? l10n.claimReferenceRequired : null;
    });
    if (_customerError != null || _amountError != null || _referenceError != null) return;
    setState(() => _busy = true);
    try {
      final claim = await ref
          .read(paymentsRepositoryProvider)
          .submitClaim(
            customerId: _customerId!,
            method: _method,
            amount: amount!,
            reference: _reference.text,
            paidOn: _paidOn,
            invoiceIds: [for (final i in _invoices) i.$1],
            note: _note.text,
            key: _key,
          );
      _key.reset();
      if (mounted) Navigator.of(context).pop(claim.id);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() {
        _busy = false;
        _error = errorText(l10n, failure);
        _amountError = failure.fieldMessages['amount'];
        _referenceError = failure.fieldMessages['reference'];
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    const gap = SizedBox(height: 16);
    final needsReference = PaymentMethod.needsReference.contains(_method);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.claimNew)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          InfoBanner(text: l10n.claimsHelp),
          gap,
          PickerField(
            label: l10n.orderCustomer,
            text: _customerName ?? l10n.orderChooseCustomer,
            error: _customerError,
            onTap: _busy || widget.customerId != null ? null : _pickCustomer,
          ),
          gap,
          DropdownButtonFormField<String>(
            initialValue: _method,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.claimMethod),
            items: [for (final m in PaymentMethod.all) DropdownMenuItem(value: m, child: Text(methodLabel(l10n, m)))],
            onChanged: _busy ? null : (m) => setState(() => _method = m ?? _method),
          ),
          gap,
          MoneyField(controller: _amount, label: l10n.orderChargeAmount, error: _amountError, enabled: !_busy),
          gap,
          TextField(
            controller: _reference,
            enabled: !_busy,
            maxLength: 64,
            decoration: InputDecoration(
              labelText: needsReference ? l10n.claimReferenceNeeded : l10n.claimReference,
              helperText: l10n.claimReferenceHelp,
              errorText: _referenceError,
            ),
          ),
          DateTile(
            label: l10n.claimPaidOn,
            date: _paidOn,
            emptyText: l10n.creditToday,
            enabled: !_busy,
            onChanged: (d) => setState(() => _paidOn = d),
          ),
          if (holds(ref, 'INVOICE_READ')) ...[
            Text(l10n.claimInvoices, style: Theme.of(context).textTheme.titleSmall),
            Text(l10n.claimInvoicesHelp, style: Theme.of(context).textTheme.bodySmall),
            Wrap(
              spacing: 8,
              children: [
                for (final invoice in _invoices)
                  InputChip(
                    label: Text(invoice.$2),
                    onDeleted: _busy ? null : () => setState(() => _invoices.remove(invoice)),
                  ),
                ActionChip(
                  avatar: const Icon(Icons.add, size: 18),
                  label: Text(l10n.sharesAdd),
                  onPressed: _busy || _customerId == null ? null : _addInvoice,
                ),
              ],
            ),
            gap,
          ],
          TextField(
            controller: _note,
            enabled: !_busy,
            maxLength: 500,
            maxLines: 3,
            minLines: 1,
            decoration: InputDecoration(labelText: l10n.stockNote),
          ),
          if (_error != null) ...[gap, Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error))],
          gap,
          BusyButton(busy: _busy, onPressed: _submit, label: l10n.claimSubmit),
        ],
      ),
    );
  }
}
