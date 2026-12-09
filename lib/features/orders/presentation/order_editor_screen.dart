import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/conversion_view.dart';
import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/generated/models/order_charge_view.dart';
import '../../../core/api/generated/models/order_line_view.dart';
import '../../../core/api/generated/models/order_view.dart';
import '../../../core/api/generated/models/product_detail.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/customers_screen.dart';
import '../../master_data/presentation/products_screen.dart';
import '../data/order_repository.dart';

/// What the line will cost, worked out as the backend does (paise, half-up
/// at each step), or null without a price. Only an estimate for the editor:
/// the saved order shows the backend's figures.
int? estimateLineTotal({
  required int? unitPrice,
  required Decimal quantity,
  Decimal? discountPercent,
  Decimal? taxRate,
}) {
  if (unitPrice == null) return null;
  final hundred = Decimal.fromInt(100);
  final amount = (Decimal.fromInt(unitPrice) * quantity).round();
  final discount = discountPercent == null
      ? Decimal.zero
      : (amount * discountPercent / hundred).toDecimal(scaleOnInfinitePrecision: 10).round();
  final tax = taxRate == null
      ? Decimal.zero
      : ((amount - discount) * taxRate / hundred).toDecimal(scaleOnInfinitePrecision: 10).round();
  return (amount - discount + tax).toBigInt().toInt();
}

/// Parses a percent typed by a user: 0 to 100 with at most 6 decimals.
Decimal? tryParsePercent(String input) {
  final value = Quantity.tryParse(input, allowZero: true);
  if (value == null || value > Decimal.fromInt(100)) return null;
  return value;
}

/// A product line being edited, with what was typed for it.
class _LineEdit {
  _LineEdit({
    required this.productId,
    required this.productName,
    required this.sku,
    required this.baseUnit,
    this.unit,
    String quantity = '',
    String price = '',
    String discount = '',
    String tax = '',
  }) : quantity = TextEditingController(text: quantity),
       price = TextEditingController(text: price),
       discount = TextEditingController(text: discount),
       tax = TextEditingController(text: tax);

  factory _LineEdit.fromView(OrderLineView line) => _LineEdit(
    productId: line.productId!,
    productName: line.productName ?? '',
    sku: line.sku ?? '',
    baseUnit: line.baseUnit ?? '',
    unit: line.unit == line.baseUnit ? null : line.unit,
    quantity: line.quantity ?? '',
    price: line.unitPrice == null ? '' : Money.toInputText(line.unitPrice!),
    discount: _percentText(line.discountPercent),
    tax: _percentText(line.taxRate),
  );

  static String _percentText(String? wire) {
    final value = wire.toDecimalOrNull();
    return value == null || value == Decimal.zero ? '' : value.toString();
  }

  final String productId;
  final String productName;
  final String sku;
  final String baseUnit;
  String? unit;
  final TextEditingController quantity;
  final TextEditingController price;
  final TextEditingController discount;
  final TextEditingController tax;
  String? quantityError;
  String? priceError;
  String? discountError;
  String? taxError;
  String? error;

  void dispose() {
    quantity.dispose();
    price.dispose();
    discount.dispose();
    tax.dispose();
  }
}

class _ChargeEdit {
  _ChargeEdit({String label = '', String amount = ''})
    : label = TextEditingController(text: label),
      amount = TextEditingController(text: amount);

  final TextEditingController label;
  final TextEditingController amount;
  String? labelError;
  String? amountError;

  void dispose() {
    label.dispose();
    amount.dispose();
  }
}

/// Writes a new order as a draft, or changes a draft: customer, godown,
/// dates, products with quantity, unit, price, discount and tax, and extra
/// charges. Nothing is reserved or owed until the draft is confirmed.
///
/// Pops the new order's id after creating, or `true` after saving a draft.
class OrderEditorScreen extends ConsumerStatefulWidget {
  const OrderEditorScreen({super.key, this.order});

  /// The draft being changed; null for a new order.
  final OrderView? order;

  @override
  ConsumerState<OrderEditorScreen> createState() => _OrderEditorScreenState();
}

class _OrderEditorScreenState extends ConsumerState<OrderEditorScreen> {
  late final OrderView? _order = widget.order;
  late String? _customerId = _order?.customer?.id;
  late String? _customerName = _order?.customer?.name;
  late String? _godownId = _order?.godownId;
  late LocalDate _requested =
      LocalDate.tryParse(_order?.requestedDate) ?? LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
  late LocalDate? _promised = LocalDate.tryParse(_order?.promisedDate);
  late final _note = TextEditingController(text: _order?.note ?? '');
  late final _lines = [for (final l in _order?.lines ?? const <OrderLineView>[]) _LineEdit.fromView(l)];
  late final _charges = [
    for (final c in _order?.charges ?? const <OrderChargeView>[])
      _ChargeEdit(label: c.label ?? '', amount: Money.toInputText(c.amount ?? 0)),
  ];
  final _key = CommandKey();

  bool _busy = false;
  String? _error;
  String? _customerError;
  String? _godownError;
  String? _linesError;

  bool get _editing => _order != null;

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
        _LineEdit(
          productId: product.id!,
          productName: product.name ?? '',
          sku: product.sku ?? '',
          baseUnit: product.baseUnit ?? '',
        ),
      );
      _linesError = null;
    });
  }

  Future<void> _pickDate({required bool promised}) async {
    final current = promised ? (_promised ?? _requested) : _requested;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(current.year + 2, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (promised) {
        _promised = LocalDate.fromDateTime(picked);
      } else {
        _requested = LocalDate.fromDateTime(picked);
      }
    });
  }

  /// The order to send, or null after marking what is wrong.
  OrderDraft? _validate(AppLocalizations l10n) {
    _customerError = _customerId == null ? l10n.orderCustomerRequired : null;
    _godownError = _godownId == null ? l10n.stockGodownRequired : null;
    _linesError = _lines.isEmpty ? l10n.stockLinesRequired : null;
    var ok = _customerError == null && _godownError == null && _linesError == null;

    final lines = <OrderLineDraft>[];
    for (final line in _lines) {
      line.error = null;
      final quantity = Quantity.tryParse(line.quantity.text);
      final priceText = line.price.text.trim();
      final price = priceText.isEmpty ? null : Money.tryParseRupees(priceText);
      final discountText = line.discount.text.trim();
      final discount = discountText.isEmpty ? null : tryParsePercent(discountText);
      final taxText = line.tax.text.trim();
      final tax = taxText.isEmpty ? null : tryParsePercent(taxText);
      line
        ..quantityError = quantity == null ? l10n.stockQuantityInvalid : null
        ..priceError = priceText.isNotEmpty && price == null ? l10n.orderPriceInvalid : null
        ..discountError = discountText.isNotEmpty && discount == null ? l10n.orderPercentInvalid : null
        ..taxError = taxText.isNotEmpty && tax == null ? l10n.orderPercentInvalid : null;
      if (quantity == null || line.priceError != null || line.discountError != null || line.taxError != null) {
        ok = false;
        continue;
      }
      lines.add(
        OrderLineDraft(
          productId: line.productId,
          productName: line.productName,
          sku: line.sku,
          baseUnit: line.baseUnit,
          quantity: quantity,
          unit: line.unit,
          unitPrice: price,
          discountPercent: discount,
          taxRate: tax,
        ),
      );
    }

    final charges = <OrderChargeDraft>[];
    for (final charge in _charges) {
      final label = charge.label.text.trim();
      final amount = Money.tryParseRupees(charge.amount.text);
      charge
        ..labelError = label.isEmpty ? l10n.orderChargeLabelRequired : null
        ..amountError = amount == null ? l10n.orderPriceInvalid : null;
      if (label.isEmpty || amount == null) {
        ok = false;
        continue;
      }
      charges.add(OrderChargeDraft(label: label, amount: amount));
    }

    if (!ok) return null;
    final note = _note.text.trim();
    return OrderDraft(
      customerId: _customerId!,
      godownId: _godownId!,
      requestedDate: _requested,
      promisedDate: _promised,
      note: note.isEmpty ? null : note,
      lines: lines,
      charges: charges,
    );
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final draft = _validate(l10n);
    setState(() => _error = null);
    if (draft == null) return;
    setState(() => _busy = true);
    final repository = ref.read(orderRepositoryProvider);
    try {
      final order = _editing
          ? await repository.updateDraft(_order!, draft, _key)
          : await repository.create(draft, _key);
      _key.reset();
      if (!mounted) return;
      if (_editing) {
        ref.invalidate(orderProvider(order.id!));
        Navigator.of(context).pop(true);
      } else {
        Navigator.of(context).pop(order.id);
      }
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.versionConflict || failure.code == ErrorCodes.invalidOrderState) {
        // Someone else changed or confirmed it meanwhile: show them the order as it is now.
        ref.invalidate(orderProvider(_order!.id!));
        setState(() => _busy = false);
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(failureMessage(l10n, failure)),
            actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
          ),
        );
        if (mounted) Navigator.of(context).pop(false);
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
    final godowns = ref.watch(allGodownsProvider);
    final list = godowns.value ?? const <GodownView>[];
    if (_godownId == null && list.length == 1) _godownId = list.single.id;
    const gap = SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(title: Text(_editing ? l10n.orderEditTitle : l10n.orderNew)),
      body: switch (godowns) {
        AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(allGodownsProvider)),
        AsyncData() when list.isEmpty => EmptyView(message: l10n.stockNoGodowns, icon: Icons.warehouse_outlined),
        AsyncData() => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            InputDecorator(
              decoration: InputDecoration(labelText: l10n.orderCustomer, errorText: _customerError),
              child: InkWell(
                onTap: _busy ? null : _pickCustomer,
                child: Row(
                  children: [
                    Expanded(child: Text(_customerName ?? l10n.orderChooseCustomer)),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              ),
            ),
            gap,
            DropdownButtonFormField<String>(
              initialValue: list.any((g) => g.id == _godownId) ? _godownId : null,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.orderGodown, errorText: _godownError),
              items: [for (final g in list) DropdownMenuItem(value: g.id, child: Text(g.name ?? ''))],
              onChanged: _busy
                  ? null
                  : (id) => setState(() {
                      _godownId = id;
                      _godownError = null;
                    }),
            ),
            gap,
            Row(
              children: [
                Expanded(
                  child: _DateField(
                    label: l10n.orderRequestedDate,
                    value: _requested.format(locale),
                    onTap: _busy ? null : () => _pickDate(promised: false),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: _DateField(
                    label: l10n.orderPromisedDate,
                    value: _promised?.format(locale) ?? l10n.orderNoDate,
                    onTap: _busy ? null : () => _pickDate(promised: true),
                    onClear: _promised == null || _busy ? null : () => setState(() => _promised = null),
                  ),
                ),
              ],
            ),
            SectionHeader(l10n.stockProducts),
            for (final line in _lines)
              _LineCard(
                key: ObjectKey(line),
                line: line,
                enabled: !_busy,
                onChanged: () => setState(() {}),
                onRemove: () => setState(() {
                  _lines.remove(line);
                  line.dispose();
                }),
              ),
            if (_linesError != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(_linesError!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: _busy ? null : _addProduct,
                icon: const Icon(Icons.add),
                label: Text(l10n.stockAddProduct),
              ),
            ),
            SectionHeader(l10n.orderCharges),
            for (final charge in _charges)
              Padding(
                key: ObjectKey(charge),
                padding: const EdgeInsets.only(bottom: 8),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Expanded(
                      flex: 3,
                      child: TextField(
                        controller: charge.label,
                        enabled: !_busy,
                        maxLength: 60,
                        decoration: InputDecoration(
                          labelText: l10n.orderChargeLabel,
                          hintText: l10n.orderChargeHint,
                          errorText: charge.labelError,
                          counterText: '',
                        ),
                      ),
                    ),
                    const SizedBox(width: 12),
                    Expanded(
                      flex: 2,
                      child: TextField(
                        controller: charge.amount,
                        enabled: !_busy,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                        decoration: InputDecoration(
                          labelText: l10n.orderChargeAmount,
                          prefixText: '₹', // l10n-ignore
                          errorText: charge.amountError,
                        ),
                        onChanged: (_) => setState(() {}),
                      ),
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete_outline),
                      tooltip: l10n.stockRemoveLine,
                      onPressed: _busy
                          ? null
                          : () => setState(() {
                              _charges.remove(charge);
                              charge.dispose();
                            }),
                    ),
                  ],
                ),
              ),
            if (_charges.length < maxOrderCharges)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _busy ? null : () => setState(() => _charges.add(_ChargeEdit())),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.orderAddCharge),
                ),
              ),
            gap,
            TextField(
              controller: _note,
              enabled: !_busy,
              maxLength: 500,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(labelText: l10n.stockNote),
            ),
            _Estimate(lines: _lines, charges: _charges),
            if (_error != null) ...[gap, Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error))],
            gap,
            Text(l10n.orderDraftNote, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            BusyButton(busy: _busy, onPressed: _save, label: l10n.orderSaveDraft),
          ],
        ),
        _ => const LoadingView(),
      },
    );
  }
}

class _DateField extends StatelessWidget {
  const _DateField({required this.label, required this.value, this.onTap, this.onClear});

  final String label;
  final String value;
  final VoidCallback? onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        suffixIcon: onClear == null
            ? const Icon(Icons.calendar_today_outlined, size: 18)
            : IconButton(icon: const Icon(Icons.clear, size: 18), onPressed: onClear),
      ),
      child: Text(value),
    ),
  );
}

/// The units a product counts in and its price per unit, once its details load.
({List<String> units, int? Function(String? unit) priceOf}) _unitsOf(ProductDetail? product, String baseUnit) {
  final conversions = product?.conversions ?? const <ConversionView>[];
  int? priceOf(String? unit) {
    final price = product?.price;
    if (price == null) return null;
    if (unit == null || unit == baseUnit) return price;
    final factor = conversions.where((c) => c.unit == unit).firstOrNull?.factor.toDecimalOrNull();
    return factor == null ? null : (Decimal.fromInt(price) * factor).round().toBigInt().toInt();
  }

  return (units: [baseUnit, for (final c in conversions) ?c.unit], priceOf: priceOf);
}

class _LineCard extends ConsumerWidget {
  const _LineCard({
    super.key,
    required this.line,
    required this.enabled,
    required this.onChanged,
    required this.onRemove,
  });

  final _LineEdit line;
  final bool enabled;
  final VoidCallback onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final product = ref.watch(productProvider(line.productId)).value;
    final (:units, :priceOf) = _unitsOf(product, line.baseUnit);
    final listPrice = priceOf(line.unit);
    final unit = line.unit ?? line.baseUnit;
    final decimalInput = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))];
    const keyboard = TextInputType.numberWithOptions(decimal: true);

    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      Text(line.productName, style: Theme.of(context).textTheme.titleMedium),
                      Text(line.sku, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: l10n.stockRemoveLine,
                  onPressed: enabled ? onRemove : null,
                ),
              ],
            ),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Column(
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Expanded(
                        child: TextField(
                          controller: line.quantity,
                          enabled: enabled,
                          keyboardType: keyboard,
                          inputFormatters: decimalInput,
                          decoration: InputDecoration(labelText: l10n.stockQuantity, errorText: line.quantityError),
                          onChanged: (_) => onChanged(),
                        ),
                      ),
                      const SizedBox(width: 12),
                      SizedBox(
                        width: 110,
                        child: DropdownButtonFormField<String>(
                          initialValue: unit,
                          isExpanded: true,
                          decoration: InputDecoration(labelText: l10n.stockUnit),
                          items: [
                            for (final u in {...units, unit}) DropdownMenuItem(value: u, child: Text(u)),
                          ],
                          onChanged: enabled
                              ? (value) {
                                  line.unit = value == line.baseUnit ? null : value;
                                  onChanged();
                                }
                              : null,
                        ),
                      ),
                    ],
                  ),
                  TextField(
                    controller: line.price,
                    enabled: enabled,
                    keyboardType: keyboard,
                    inputFormatters: decimalInput,
                    decoration: InputDecoration(
                      labelText: l10n.orderPricePer(unit),
                      prefixText: '₹', // l10n-ignore
                      hintText: listPrice == null ? null : Money.toInputText(listPrice),
                      helperText: listPrice == null
                          ? l10n.orderNoListPrice
                          : l10n.orderListPrice(Money.format(listPrice, locale: locale)),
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
                      child: Text(line.error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
                    ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The total as it stands, while every line has a price.
class _Estimate extends ConsumerWidget {
  const _Estimate({required this.lines, required this.charges});

  final List<_LineEdit> lines;
  final List<_ChargeEdit> charges;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    if (lines.isEmpty) return const SizedBox.shrink();
    var total = 0;
    for (final line in lines) {
      final quantity = Quantity.tryParse(line.quantity.text);
      final own = line.price.text.trim().isEmpty ? null : Money.tryParseRupees(line.price.text);
      final listPrice = _unitsOf(ref.watch(productProvider(line.productId)).value, line.baseUnit).priceOf(line.unit);
      final lineTotal = quantity == null
          ? null
          : estimateLineTotal(
              unitPrice: own ?? listPrice,
              quantity: quantity,
              discountPercent: tryParsePercent(line.discount.text.trim().isEmpty ? '0' : line.discount.text),
              taxRate: tryParsePercent(line.tax.text.trim().isEmpty ? '0' : line.tax.text),
            );
      if (lineTotal == null) {
        return Padding(
          padding: const EdgeInsets.only(top: 8),
          child: Text(l10n.orderEstimateUnknown, style: Theme.of(context).textTheme.bodySmall),
        );
      }
      total += lineTotal;
    }
    for (final charge in charges) {
      total += Money.tryParseRupees(charge.amount.text) ?? 0;
    }
    return Padding(
      padding: const EdgeInsets.only(top: 8),
      child: Row(
        children: [
          Expanded(child: Text(l10n.orderEstimate, style: Theme.of(context).textTheme.titleMedium)),
          MoneyText(total, style: Theme.of(context).textTheme.titleMedium),
        ],
      ),
    );
  }
}
