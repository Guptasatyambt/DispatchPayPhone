import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/invoice_charge_view.dart';
import '../../../core/api/generated/models/invoice_line_view.dart';
import '../../../core/api/generated/models/invoice_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../orders/data/order_repository.dart';
import '../../orders/presentation/charge_row.dart';
import '../../orders/presentation/product_lines.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../payments/presentation/payment_form.dart';
import '../data/receivables_repository.dart';
import 'receivable_texts.dart';

/// A line of the invoice being priced, with what was typed for it.
class _PriceEdit {
  _PriceEdit(this.line)
    : quantity = line.quantity.toDecimalOrNull() ?? Decimal.zero,
      price = TextEditingController(text: line.unitPrice == null ? '' : Money.toInputText(line.unitPrice!)),
      discount = TextEditingController(text: _percentText(line.discountPercent)),
      tax = TextEditingController(text: _percentText(line.taxRate));

  static String _percentText(String? wire) {
    final value = wire.toDecimalOrNull();
    return value == null || value == Decimal.zero ? '' : value.toString();
  }

  final InvoiceLineView line;

  /// Zero once a reversal took the whole line back; such a line needs no price.
  final Decimal quantity;
  final TextEditingController price;
  final TextEditingController discount;
  final TextEditingController tax;
  String? priceError;
  String? discountError;
  String? taxError;
  String? error;

  String get unit => line.unit ?? line.baseUnit ?? '';

  void dispose() {
    price.dispose();
    discount.dispose();
    tax.dispose();
  }
}

/// Prices an invoice waiting for prices (from a dispatch or issued by hand):
/// each line's price, discount and tax, its charges, due date and note. It
/// becomes owed once every line with a quantity has a price.
///
/// Pops the invoice as saved.
class PriceInvoiceScreen extends ConsumerStatefulWidget {
  const PriceInvoiceScreen({super.key, required this.invoice});

  final InvoiceView invoice;

  @override
  ConsumerState<PriceInvoiceScreen> createState() => _PriceInvoiceScreenState();
}

class _PriceInvoiceScreenState extends ConsumerState<PriceInvoiceScreen> {
  late final InvoiceView _invoice = widget.invoice;
  late final _lines = [for (final l in _invoice.lines ?? const <InvoiceLineView>[]) _PriceEdit(l)];
  late final List<InvoiceChargeView> _savedCharges = _invoice.charges ?? const [];
  late final _charges = [for (final c in _savedCharges) ChargeEdit.saved(c.label ?? '', c.amount ?? 0)];

  /// The type of each charge as it was saved; new ones are `OTHER`.
  late final _chargeTypes = <ChargeEdit, String>{
    for (var i = 0; i < _charges.length; i++) _charges[i]: _savedCharges[i].type?.json ?? ChargeType.other,
  };
  late final LocalDate? _invoiceDate = LocalDate.tryParse(_invoice.invoiceDate);
  late LocalDate? _due = LocalDate.tryParse(_invoice.dueDate);
  late final _note = TextEditingController(text: _invoice.note ?? '');
  final _key = CommandKey();

  bool _busy = false;
  String? _error;

  List<ChargeGoods> get _goods => [
    for (final l in _lines)
      if (l.quantity > Decimal.zero) (quantity: l.quantity, unit: l.unit),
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

  Future<void> _pickDue() async {
    final first = _invoiceDate ?? LocalDate(2000, 1, 1);
    final current = _due ?? first;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(first.year, first.month, first.day),
      lastDate: DateTime(current.year + 2, 12, 31),
    );
    if (picked != null && mounted) setState(() => _due = LocalDate.fromDateTime(picked));
  }

  /// The prices to send, or null after marking what is wrong.
  List<InvoiceLinePrice>? _validateLines(AppLocalizations l10n) {
    var ok = true;
    final prices = <InvoiceLinePrice>[];
    for (final line in _lines) {
      line.error = null;
      final priceText = line.price.text.trim();
      final price = priceText.isEmpty ? null : Money.tryParseRupees(priceText);
      final discountText = line.discount.text.trim();
      final discount = discountText.isEmpty ? Decimal.zero : tryParsePercent(discountText);
      final taxText = line.tax.text.trim();
      final tax = taxText.isEmpty ? Decimal.zero : tryParsePercent(taxText);
      line
        ..priceError = priceText.isEmpty
            // A priced line cannot lose its price, and a line with goods needs one.
            ? (line.quantity > Decimal.zero || line.line.unitPrice != null ? l10n.invoicePriceRequired : null)
            : price == null
            ? l10n.orderPriceInvalid
            : null
        ..discountError = discount == null ? l10n.orderPercentInvalid : null
        ..taxError = tax == null ? l10n.orderPercentInvalid : null;
      if (line.priceError != null || discount == null || tax == null) {
        ok = false;
        continue;
      }
      prices.add((invoiceLineId: line.line.id!, unitPrice: price, discountPercent: discount, taxRate: tax));
    }
    return ok ? prices : null;
  }

  /// The charges to send when they changed, or null to keep them; `false` after marking what is wrong.
  (bool, List<InvoiceCharge>?) _validateCharges(AppLocalizations l10n) {
    final goods = _goods;
    final charges = <InvoiceCharge>[];
    var ok = true;
    for (final charge in _charges) {
      final amount = charge.validate(l10n, goods);
      if (amount == null) {
        ok = false;
        continue;
      }
      charges.add((type: _chargeTypes[charge] ?? ChargeType.other, label: charge.storedLabel(), amount: amount));
    }
    if (!ok) return (false, null);
    final unchanged =
        charges.length == _savedCharges.length &&
        [
          for (var i = 0; i < charges.length; i++)
            charges[i].label == _savedCharges[i].label && charges[i].amount == _savedCharges[i].amount,
        ].every((same) => same);
    return (true, unchanged ? null : charges);
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final lines = _validateLines(l10n);
    final (chargesOk, charges) = _validateCharges(l10n);
    setState(() => _error = null);
    if (lines == null || !chargesOk) return;
    setState(() => _busy = true);
    try {
      final saved = await ref
          .read(receivablesRepositoryProvider)
          .price(
            _invoice,
            lines: lines,
            charges: charges,
            dueDate: _due == LocalDate.tryParse(_invoice.dueDate) ? null : _due,
            note: _note.text.trim() == (_invoice.note ?? '') ? null : _note.text,
            key: _key,
          );
      _key.reset();
      if (mounted) Navigator.of(context).pop(saved);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.versionConflict || failure.kind == FailureKind.conflict) {
        // Someone priced or changed it meanwhile: show them the invoice as it is now.
        ref.invalidate(invoiceProvider(_invoice.id!));
        setState(() => _busy = false);
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(failureMessage(l10n, failure)),
            actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
          ),
        );
        if (mounted) Navigator.of(context).pop();
        return;
      }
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
    return FormPage(
      error: error,
      title: l10n.invoicePriceTitle,
      submit: BusyButton(busy: _busy, onPressed: _save, label: l10n.invoicePriceSave),
      children: [
        HeroCard(
          accent: BrandAccent.orange,
          icon: Icons.request_quote_outlined,
          title: _invoice.customer?.name ?? '',
          meta: [
            invoiceTitle(l10n, _invoice.number, _invoice.kind?.json),
            if (_invoiceDate != null) _invoiceDate.format(locale),
          ].join(' · '),
        ),
        const SizedBox(height: 12),
        InfoBanner(text: l10n.invoicePriceHelp, inset: false),
        FormSection(
          title: l10n.stockProducts,
          children: [
            for (final line in _lines)
              _PriceCard(key: ObjectKey(line), line: line, enabled: !_busy, onChanged: () => setState(() {})),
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
          children: [
            DateField(
              label: l10n.invoiceDueDate,
              value: _due?.format(locale) ?? l10n.invoiceDueFromTerms,
              onTap: _busy ? null : _pickDue,
            ),
            NoteField(controller: _note, enabled: !_busy),
          ],
        ),
        _PricedTotal(lines: _lines, charges: _charges, goods: _goods),
      ],
    );
  }
}

class _PriceCard extends StatelessWidget {
  const _PriceCard({super.key, required this.line, required this.enabled, required this.onChanged});

  final _PriceEdit line;
  final bool enabled;
  final VoidCallback onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final theme = Theme.of(context);
    final decimalInput = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))];
    const keyboard = TextInputType.numberWithOptions(decimal: true);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 12, 12, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FormLine(
              title: line.line.productName ?? '',
              subtitle: [
                line.line.sku ?? '',
                Quantity.formatWithUnit(line.quantity, line.unit, locale: locale),
              ].join(' · '),
            ),
            const SizedBox(height: 8),
            TextField(
              controller: line.price,
              enabled: enabled,
              keyboardType: keyboard,
              inputFormatters: decimalInput,
              decoration: InputDecoration(
                labelText: l10n.orderPricePer(line.unit),
                prefixText: '₹', // l10n-ignore
                errorText: line.priceError,
              ),
              onChanged: (_) => onChanged(),
            ),
            Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Expanded(
                  child: TextField(
                    controller: line.discount,
                    enabled: enabled,
                    keyboardType: keyboard,
                    inputFormatters: decimalInput,
                    decoration: InputDecoration(
                      labelText: l10n.orderDiscount,
                      suffixText: '%', // l10n-ignore
                      errorText: line.discountError,
                    ),
                    onChanged: (_) => onChanged(),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: TextField(
                    controller: line.tax,
                    enabled: enabled,
                    keyboardType: keyboard,
                    inputFormatters: decimalInput,
                    decoration: InputDecoration(
                      labelText: l10n.orderTax,
                      suffixText: '%', // l10n-ignore
                      errorText: line.taxError,
                    ),
                    onChanged: (_) => onChanged(),
                  ),
                ),
              ],
            ),
            if (line.error != null)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Text(line.error!, style: TextStyle(color: theme.colorScheme.error)),
              ),
          ],
        ),
      ),
    );
  }
}

/// The total once every line with goods has a price; zero is refused by the backend.
class _PricedTotal extends StatelessWidget {
  const _PricedTotal({required this.lines, required this.charges, required this.goods});

  final List<_PriceEdit> lines;
  final List<ChargeEdit> charges;
  final List<ChargeGoods> goods;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    var total = 0;
    for (final line in lines) {
      if (line.quantity == Decimal.zero) continue;
      final lineTotal = estimateLineTotal(
        unitPrice: Money.tryParseRupees(line.price.text),
        quantity: line.quantity,
        discountPercent: tryParsePercent(line.discount.text.trim().isEmpty ? '0' : line.discount.text),
        taxRate: tryParsePercent(line.tax.text.trim().isEmpty ? '0' : line.tax.text),
      );
      if (lineTotal == null) {
        return Padding(
          padding: const EdgeInsets.only(top: 16),
          child: Text(l10n.orderEstimateUnknown, style: theme.textTheme.bodySmall),
        );
      }
      total += lineTotal;
    }
    for (final charge in charges) {
      total += charge.amountFor(goods) ?? 0;
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        FormTotal(label: l10n.orderEstimate, value: MoneyText(total)),
        if (total == 0)
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: Text(
              l10n.invoiceTotalZero,
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
            ),
          ),
      ],
    );
  }
}
