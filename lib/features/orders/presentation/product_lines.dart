import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/conversion_view.dart';
import '../../../core/api/generated/models/order_line_view.dart';
import '../../../core/api/generated/models/product_detail.dart';
import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/data/master_data_repository.dart';
import '../data/order_repository.dart';
import 'charge_row.dart';

// Product lines with quantity, unit, price, discount and tax, shared by the
// order editor and the invoice issuer.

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
class ProductLineEdit {
  ProductLineEdit({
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

  factory ProductLineEdit.fromView(OrderLineView line) => ProductLineEdit(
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

  /// The line as typed, or null after marking what is wrong. An empty price
  /// is left to the product's price.
  OrderLineDraft? validate(AppLocalizations l10n) {
    error = null;
    final parsedQuantity = Quantity.tryParse(quantity.text);
    final priceText = price.text.trim();
    final parsedPrice = priceText.isEmpty ? null : Money.tryParseRupees(priceText);
    final discountText = discount.text.trim();
    final parsedDiscount = discountText.isEmpty ? null : tryParsePercent(discountText);
    final taxText = tax.text.trim();
    final parsedTax = taxText.isEmpty ? null : tryParsePercent(taxText);
    quantityError = parsedQuantity == null ? l10n.stockQuantityInvalid : null;
    priceError = priceText.isNotEmpty && parsedPrice == null ? l10n.orderPriceInvalid : null;
    discountError = discountText.isNotEmpty && parsedDiscount == null ? l10n.orderPercentInvalid : null;
    taxError = taxText.isNotEmpty && parsedTax == null ? l10n.orderPercentInvalid : null;
    if (parsedQuantity == null || priceError != null || discountError != null || taxError != null) return null;
    return OrderLineDraft(
      productId: productId,
      productName: productName,
      sku: sku,
      baseUnit: baseUnit,
      quantity: parsedQuantity,
      unit: unit,
      unitPrice: parsedPrice,
      discountPercent: parsedDiscount,
      taxRate: parsedTax,
    );
  }

  void dispose() {
    quantity.dispose();
    price.dispose();
    discount.dispose();
    tax.dispose();
  }
}

class DateField extends StatelessWidget {
  const DateField({super.key, required this.label, required this.value, this.error, this.onTap, this.onClear});

  final String label;
  final String value;
  final String? error;
  final VoidCallback? onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        errorText: error,
        enabled: onTap != null,
        prefixIcon: const Icon(Icons.calendar_today_outlined, size: 18),
        suffixIcon: onClear == null ? null : IconButton(icon: const Icon(Icons.clear, size: 18), onPressed: onClear),
      ),
      child: Text(value),
    ),
  );
}

/// The units a product counts in and its price per unit, once its details load.
({List<String> units, int? Function(String? unit) priceOf}) unitsOf(ProductDetail? product, String baseUnit) {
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

class ProductLineCard extends ConsumerWidget {
  const ProductLineCard({
    super.key,
    required this.line,
    required this.enabled,
    required this.onChanged,
    required this.onRemove,
  });

  final ProductLineEdit line;
  final bool enabled;
  final VoidCallback onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final product = ref.watch(productProvider(line.productId)).value;
    final (:units, :priceOf) = unitsOf(product, line.baseUnit);
    final listPrice = priceOf(line.unit);
    final unit = line.unit ?? line.baseUnit;
    final decimalInput = [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))];
    const keyboard = TextInputType.numberWithOptions(decimal: true);

    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 8, right: 10),
                  child: AccentBadge(icon: Icons.inventory_2_outlined, accent: BrandAccent.blue, size: 36),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      Text(line.productName, style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700)),
                      Text(line.sku, style: theme.textTheme.bodySmall),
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
class LinesEstimate extends ConsumerWidget {
  const LinesEstimate({super.key, required this.lines, required this.charges, required this.goods});

  final List<ProductLineEdit> lines;
  final List<ChargeEdit> charges;
  final List<ChargeGoods> goods;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    if (lines.isEmpty) return const SizedBox.shrink();
    var total = 0;
    for (final line in lines) {
      final quantity = Quantity.tryParse(line.quantity.text);
      final own = line.price.text.trim().isEmpty ? null : Money.tryParseRupees(line.price.text);
      final listPrice = unitsOf(ref.watch(productProvider(line.productId)).value, line.baseUnit).priceOf(line.unit);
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
          padding: const EdgeInsets.only(top: 16),
          child: Text(l10n.orderEstimateUnknown, style: Theme.of(context).textTheme.bodySmall),
        );
      }
      total += lineTotal;
    }
    for (final charge in charges) {
      total += charge.amountFor(goods) ?? 0;
    }
    return FormTotal(label: l10n.orderEstimate, value: MoneyText(total));
  }
}
