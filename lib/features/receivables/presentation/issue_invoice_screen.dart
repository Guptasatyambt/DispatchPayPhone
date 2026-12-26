import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/invoice_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/design.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/customers_screen.dart';
import '../../master_data/presentation/products_screen.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../orders/data/order_repository.dart';
import '../../orders/presentation/charge_row.dart';
import '../../orders/presentation/product_lines.dart';
import '../../payments/presentation/payment_form.dart';
import '../data/receivables_repository.dart';
import 'invoice_detail_screen.dart';

/// Issues an invoice by hand (a counter sale, say): customer, dates, products
/// with quantity, unit, price, discount and tax, and extra charges. It is
/// numbered like dispatch invoices. A line without a price takes the
/// product's; with neither, the invoice waits for prices.
///
/// Pops the issued invoice; [embedded] (opened from the menu) opens it
/// instead and starts a fresh form.
class IssueInvoiceScreen extends ConsumerStatefulWidget {
  const IssueInvoiceScreen({super.key, this.embedded = false, this.customerId, this.customerName});

  final bool embedded;
  final String? customerId;
  final String? customerName;

  @override
  ConsumerState<IssueInvoiceScreen> createState() => _IssueInvoiceScreenState();
}

class _IssueInvoiceScreenState extends ConsumerState<IssueInvoiceScreen> {
  int _form = 0;

  Future<void> _issued(InvoiceView invoice) async {
    final l10n = context.l10n;
    if (!widget.embedded) {
      Navigator.of(context).pop(invoice);
      return;
    }
    setState(() => _form++);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.invoiceIssued(invoice.number ?? ''))));
    await pushPage<void>(context, InvoiceDetailScreen(invoiceId: invoice.id!));
  }

  @override
  Widget build(BuildContext context) {
    final form = _IssueForm(
      key: ValueKey(_form),
      customerId: widget.customerId,
      customerName: widget.customerName,
      onIssued: _issued,
    );
    if (widget.embedded) return form;
    return Scaffold(
      appBar: AppBar(title: Text(context.l10n.invoiceNew)),
      body: form,
    );
  }
}

class _IssueForm extends ConsumerStatefulWidget {
  const _IssueForm({super.key, this.customerId, this.customerName, required this.onIssued});

  final String? customerId;
  final String? customerName;
  final ValueChanged<InvoiceView> onIssued;

  @override
  ConsumerState<_IssueForm> createState() => _IssueFormState();
}

class _IssueFormState extends ConsumerState<_IssueForm> {
  late String? _customerId = widget.customerId;
  late String? _customerName = widget.customerName;
  late LocalDate _date = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());

  /// Null: the customer's payment terms decide.
  LocalDate? _due;
  final _note = TextEditingController();
  final _lines = <ProductLineEdit>[];
  final _charges = <ChargeEdit>[];
  final _key = CommandKey();

  bool _busy = false;
  String? _error;
  String? _customerError;
  String? _linesError;
  String? _dueError;

  List<ChargeGoods> get _goods => [
    for (final l in _lines)
      if (Quantity.tryParse(l.quantity.text) case final q?) (quantity: q, unit: l.unit ?? l.baseUnit),
  ];

  @override
  void dispose() {
    _note.dispose();
    for (final l in _lines) {
      l.dispose();
    }
    for (final c in _charges) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickCustomer() async {
    final customer = await showCustomerPicker(context);
    if (customer == null || !mounted) return;
    setState(() {
      _customerId = customer.id;
      _customerName = customer.name;
      _customerError = null;
    });
  }

  Future<void> _addProduct() async {
    final l10n = context.l10n;
    if (_lines.length >= maxOrderLines) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.orderTooManyLines(maxOrderLines))));
      return;
    }
    final product = await showProductPicker(context);
    if (product == null || !mounted) return;
    if (_lines.any((l) => l.productId == product.id)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.stockProductAlreadyAdded)));
      return;
    }
    setState(() {
      _lines.add(
        ProductLineEdit(
          productId: product.id!,
          productName: product.name ?? '',
          sku: product.sku ?? '',
          baseUnit: product.baseUnit ?? '',
        ),
      );
      _linesError = null;
    });
  }

  Future<void> _pickDate({required bool due}) async {
    final current = due ? (_due ?? _date) : _date;
    final first = due ? _date : LocalDate(2000, 1, 1);
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(first.year, first.month, first.day),
      lastDate: DateTime(current.year + 2, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (due) {
        _due = LocalDate.fromDateTime(picked);
      } else {
        _date = LocalDate.fromDateTime(picked);
      }
      _dueError = null;
    });
  }

  /// The invoice to send, or null after marking what is wrong.
  IssuedInvoice? _validate(AppLocalizations l10n) {
    _customerError = _customerId == null ? l10n.orderCustomerRequired : null;
    _linesError = _lines.isEmpty ? l10n.stockLinesRequired : null;
    _dueError = _due != null && _due!.isBefore(_date) ? l10n.invoiceDueBeforeDate : null;
    var ok = _customerError == null && _linesError == null && _dueError == null;

    final lines = <OrderLineDraft>[];
    for (final line in _lines) {
      final draft = line.validate(l10n);
      if (draft == null) {
        ok = false;
      } else {
        lines.add(draft);
      }
    }

    final charges = <InvoiceCharge>[];
    final goods = _goods;
    for (final charge in _charges) {
      final amount = charge.validate(l10n, goods);
      if (amount == null) {
        ok = false;
        continue;
      }
      charges.add((type: ChargeType.other, label: charge.storedLabel(), amount: amount));
    }

    if (!ok) return null;
    final note = _note.text.trim();
    return IssuedInvoice(
      customerId: _customerId!,
      invoiceDate: _date,
      dueDate: _due,
      lines: lines,
      charges: charges,
      note: note.isEmpty ? null : note,
    );
  }

  Future<void> _issue() async {
    final l10n = context.l10n;
    final invoice = _validate(l10n);
    setState(() => _error = null);
    if (invoice == null) return;
    setState(() => _busy = true);
    try {
      final issued = await ref.read(receivablesRepositoryProvider).issue(invoice, _key);
      _key.reset();
      // An invoice issued without prices notifies the managers.
      ref.invalidate(unreadNotificationsProvider);
      if (mounted) widget.onIssued(issued);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() {
        _busy = false;
        _error = errorText(l10n, failure);
        for (final entry in failure.fieldMessages.entries) {
          final match = RegExp(r'^lines\[(\d+)\]').firstMatch(entry.key);
          final index = match == null ? null : int.parse(match[1]!);
          if (index != null && index < _lines.length) _lines[index].error = entry.value;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final error = _error;
    final linesError = _linesError;
    return Column(
      children: [
        Expanded(
          child: ListView(
            padding: designPagePadding,
            children: [
              FormSection(
                children: [
                  PickerField(
                    label: l10n.orderCustomer,
                    text: _customerName ?? l10n.orderChooseCustomer,
                    error: _customerError,
                    onTap: _busy || widget.customerId != null ? null : _pickCustomer,
                  ),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: DateField(
                          label: l10n.invoiceDate,
                          value: _date.format(locale),
                          onTap: _busy ? null : () => _pickDate(due: false),
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: DateField(
                          label: l10n.invoiceDueDate,
                          value: _due?.format(locale) ?? l10n.invoiceDueFromTerms,
                          error: _dueError,
                          onTap: _busy ? null : () => _pickDate(due: true),
                          onClear: _due == null || _busy ? null : () => setState(() => _due = null),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
              FormSection(
                title: l10n.stockProducts,
                children: [
                  for (final line in _lines)
                    ProductLineCard(
                      key: ObjectKey(line),
                      line: line,
                      enabled: !_busy,
                      onChanged: () => setState(() {}),
                      onRemove: () => setState(() {
                        _lines.remove(line);
                        line.dispose();
                      }),
                    ),
                  if (linesError != null)
                    Text(linesError, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                  OutlinedButton.icon(
                    onPressed: _busy ? null : _addProduct,
                    icon: const Icon(Icons.add),
                    label: Text(l10n.stockAddProduct),
                  ),
                ],
              ),
              FormSection(
                title: l10n.orderCharges,
                children: [
                  for (final charge in _charges)
                    ChargeRow(
                      key: ObjectKey(charge),
                      charge: charge,
                      goods: _goods,
                      enabled: !_busy,
                      onChanged: () => setState(() {}),
                      onRemove: () => setState(() {
                        _charges.remove(charge);
                        charge.dispose();
                      }),
                    ),
                  if (_charges.length < maxOrderCharges)
                    Align(
                      alignment: AlignmentDirectional.centerStart,
                      child: TextButton.icon(
                        onPressed: _busy ? null : () => setState(() => _charges.add(ChargeEdit())),
                        icon: const Icon(Icons.add),
                        label: Text(l10n.orderAddCharge),
                      ),
                    ),
                ],
              ),
              FormSection(
                children: [NoteField(controller: _note, enabled: !_busy)],
              ),
              LinesEstimate(lines: _lines, charges: _charges, goods: _goods),
            ],
          ),
        ),
        FormSubmitBar(
          error: error,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              BusyButton(busy: _busy, onPressed: _issue, label: l10n.invoiceIssue),
              const SizedBox(height: 6),
              Text(l10n.invoiceIssueHelp, style: Theme.of(context).textTheme.bodySmall, textAlign: TextAlign.center),
            ],
          ),
        ),
      ],
    );
  }
}
