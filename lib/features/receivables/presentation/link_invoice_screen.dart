import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/dispatch_line_view.dart';
import '../../../core/api/generated/models/dispatch_view.dart';
import '../../../core/api/generated/models/invoice_suggestion.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../orders/presentation/charge_row.dart';
import '../../orders/presentation/product_lines.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../payments/presentation/payment_form.dart';
import '../data/receivables_repository.dart';
import 'invoices_screen.dart';
import 'receivable_texts.dart';

/// Links a confirmed dispatch to its invoice: a new one made outside
/// DispatchPay (filled in from what the dispatch is worth at its order's
/// prices) or one already recorded for the customer. Pops the invoice's id
/// and number once linked.
class LinkInvoiceScreen extends ConsumerStatefulWidget {
  const LinkInvoiceScreen({super.key, required this.dispatch});

  final DispatchView dispatch;

  @override
  ConsumerState<LinkInvoiceScreen> createState() => _LinkInvoiceScreenState();
}

class _LinkInvoiceScreenState extends ConsumerState<LinkInvoiceScreen> {
  bool _new = true;
  final _number = TextEditingController();
  late LocalDate _date = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
  LocalDate? _due;
  final _goods = TextEditingController();
  final _discount = TextEditingController();
  final _tax = TextEditingController();
  final _note = TextEditingController();
  final _charges = <ChargeEdit>[];
  String? _existingId;
  String? _existingLabel;
  bool _prefilled = false;
  final _key = CommandKey();

  bool _busy = false;

  /// The dispatch's lines in their own units, for per-unit charges.
  late final List<ChargeGoods> _chargeGoods = [
    for (final l in widget.dispatch.lines ?? const <DispatchLineView>[])
      if (l.quantity.toDecimalOrNull() case final q?) (quantity: q, unit: l.unit ?? ''),
  ];
  String? _error;
  String? _numberError;
  String? _goodsError;
  String? _discountError;
  String? _taxError;
  String? _existingError;

  @override
  void dispose() {
    for (final c in [_number, _goods, _discount, _tax, _note]) {
      c.dispose();
    }
    for (final c in _charges) {
      c.dispose();
    }
    super.dispose();
  }

  /// Fills the amounts in from the suggestion, once.
  void _prefill(InvoiceSuggestion suggestion) {
    if (_prefilled) return;
    _prefilled = true;
    if (suggestion.goodsAmount case final goods?) _goods.text = Money.toInputText(goods);
    if (suggestion.discountAmount case final discount? when discount != 0) {
      _discount.text = Money.toInputText(discount);
    }
    if (suggestion.taxAmount case final tax? when tax != 0) _tax.text = Money.toInputText(tax);
  }

  /// An optional amount: 0 when empty, null when it cannot be read.
  static int? _optional(String text) => text.trim().isEmpty ? 0 : Money.tryParseRupees(text);

  int? get _total {
    final goods = Money.tryParseRupees(_goods.text);
    final discount = _optional(_discount.text);
    final tax = _optional(_tax.text);
    if (goods == null || discount == null || tax == null) return null;
    var total = goods - discount + tax;
    for (final c in _charges) {
      final amount = c.amountFor(_chargeGoods);
      if (amount == null) return null;
      total += amount;
    }
    return total;
  }

  Future<void> _pickDate({required bool due}) async {
    final start = due ? (_due ?? _date) : _date;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(start.year, start.month, start.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(start.year + 2, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (due) {
        _due = LocalDate.fromDateTime(picked);
      } else {
        _date = LocalDate.fromDateTime(picked);
      }
    });
  }

  Future<void> _pickExisting() async {
    final l10n = context.l10n;
    final customerId = widget.dispatch.customer?.id;
    if (customerId == null) return;
    final invoice = await showInvoicePicker(context, customerId: customerId);
    if (invoice == null || !mounted) return;
    setState(() {
      _existingId = invoice.id;
      _existingLabel = invoiceTitle(l10n, invoice.number, invoice.kind?.json);
      _existingError = null;
    });
  }

  /// The invoice to record, or null after marking what is wrong.
  ExternalInvoice? _validateNew(AppLocalizations l10n) {
    final goods = Money.tryParseRupees(_goods.text);
    final discount = _optional(_discount.text);
    final tax = _optional(_tax.text);
    _numberError = _number.text.trim().isEmpty ? l10n.invoiceNumberRequired : null;
    _goodsError = goods == null ? l10n.invoiceAmountInvalid : null;
    _discountError = discount == null ? l10n.invoiceAmountInvalid : null;
    _taxError = tax == null ? l10n.invoiceAmountInvalid : null;
    var ok = [_numberError, _goodsError, _discountError, _taxError].every((e) => e == null);
    final charges = <InvoiceCharge>[if (tax != null && tax != 0) (type: ChargeType.tax, label: null, amount: tax)];
    for (final c in _charges) {
      final amount = c.validate(l10n, _chargeGoods);
      if (amount == null) {
        ok = false;
        continue;
      }
      charges.add((type: ChargeType.other, label: c.storedLabel(), amount: amount));
    }
    if (!ok) return null;
    final note = _note.text.trim();
    return ExternalInvoice(
      number: _number.text.trim(),
      invoiceDate: _date,
      dueDate: _due,
      goodsAmount: goods!,
      discountAmount: discount!,
      charges: charges,
      note: note.isEmpty ? null : note,
    );
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    setState(() => _error = null);
    ExternalInvoice? invoice;
    if (_new) {
      invoice = _validateNew(l10n);
      setState(() {});
      if (invoice == null) return;
    } else if (_existingId == null) {
      setState(() => _existingError = l10n.invoiceChooseRequired);
      return;
    }
    setState(() => _busy = true);
    final repository = ref.read(receivablesRepositoryProvider);
    try {
      final linked = invoice != null
          ? await repository.linkNew(widget.dispatch.id!, invoice, _key)
          : await repository.linkExisting(widget.dispatch.id!, _existingId!, _key);
      _key.reset();
      ref.invalidate(invoiceSuggestionProvider(widget.dispatch.id!));
      if (mounted) Navigator.of(context).pop((id: linked.id!, number: linked.number ?? ''));
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() {
        _busy = false;
        // A number already recorded with other details: it should be picked instead.
        _error = _new && failure.code == ErrorCodes.conflict ? l10n.invoiceNumberTaken : errorText(l10n, failure);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final money = Localizations.localeOf(context).languageCode;
    final suggestion = ref.watch(invoiceSuggestionProvider(widget.dispatch.id!));
    if (suggestion.value case final s?) _prefill(s);
    final error = _error;
    final total = _total;

    Widget amountField(TextEditingController controller, String label, String? errorText) => TextField(
      controller: controller,
      enabled: !_busy,
      keyboardType: const TextInputType.numberWithOptions(decimal: true),
      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
      decoration: InputDecoration(labelText: label, prefixText: '₹ ', errorText: errorText), // l10n-ignore
      onChanged: (_) => setState(() {}),
    );

    return FormPage(
      error: error,
      title: l10n.invoiceLink,
      submit: BusyButton(busy: _busy, onPressed: _submit, label: l10n.invoiceLink),
      children: [
        InfoBanner(text: l10n.invoiceLinkHelp, inset: false),
        const SizedBox(height: 12),
        HeroCard(
          accent: BrandAccent.blue,
          icon: Icons.local_shipping_outlined,
          title: widget.dispatch.number ?? '',
          meta: widget.dispatch.customer?.name,
          footer: switch (suggestion.value) {
            final s? => Text(
              l10n.invoiceWorth(
                Money.format(s.goodsAmount ?? 0, locale: money),
                Money.format(s.discountAmount ?? 0, locale: money),
                Money.format(s.taxAmount ?? 0, locale: money),
              ),
              style: Theme.of(context).textTheme.bodySmall,
            ),
            null => null,
          },
        ),
        if (suggestion.value?.linkedInvoices case final linked? when linked.isNotEmpty) ...[
          DashboardSectionTitle(l10n.invoiceLinkedInvoices),
          for (final i in linked) InvoiceTile(invoice: i),
        ],
        const SizedBox(height: 16),
        SegmentedButton<bool>(
          segments: [
            ButtonSegment(value: true, label: Text(l10n.invoiceLinkNew)),
            ButtonSegment(value: false, label: Text(l10n.invoiceLinkExisting)),
          ],
          selected: {_new},
          onSelectionChanged: _busy ? null : (value) => setState(() => _new = value.single),
        ),
        if (_new) ...[
          FormSection(
            children: [
              TextField(
                controller: _number,
                enabled: !_busy,
                maxLength: 40,
                decoration: InputDecoration(labelText: l10n.invoiceNumber, errorText: _numberError),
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
                      value: _due?.format(locale) ?? l10n.invoiceDueDefault,
                      onTap: _busy ? null : () => _pickDate(due: true),
                      onClear: _due == null || _busy ? null : () => setState(() => _due = null),
                    ),
                  ),
                ],
              ),
            ],
          ),
          FormSection(
            title: l10n.invoiceAmountsTitle,
            children: [
              amountField(_goods, l10n.invoiceGoodsAmount, _goodsError),
              amountField(_discount, l10n.invoiceDiscountAmount, _discountError),
              amountField(_tax, l10n.invoiceTaxAmount, _taxError),
            ],
          ),
          FormSection(
            title: l10n.orderCharges,
            children: [
              for (final c in _charges)
                ChargeRow(
                  key: ObjectKey(c),
                  charge: c,
                  goods: _chargeGoods,
                  enabled: !_busy,
                  onChanged: () => setState(() {}),
                  onRemove: () => setState(() {
                    _charges.remove(c);
                    c.dispose();
                  }),
                ),
              if (_charges.length < 9)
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
          FormTotal(
            label: l10n.orderTotal,
            value: total == null ? const Text('—') : MoneyText(total), // l10n-ignore
          ),
        ] else
          FormSection(
            children: [
              PickerField(
                label: l10n.creditInvoice,
                text: _existingLabel ?? l10n.invoiceChoose,
                error: _existingError,
                onTap: _busy ? null : _pickExisting,
              ),
            ],
          ),
      ],
    );
  }
}
