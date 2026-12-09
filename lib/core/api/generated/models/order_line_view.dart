// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_line_view.freezed.dart';
part 'order_line_view.g.dart';

/// Quantities are in <code>baseUnit</code> except <code>quantity</code> (in <code>unit</code>). Amounts are in.
///  paise, for the ordered quantity less what was cancelled; <code>null</code> while a draft line has.
///  no price and its product has none either.
@Freezed()
abstract class OrderLineView with _$OrderLineView {
  const factory OrderLineView({
    int? amount,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    String? baseUnit,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? cancelledQuantity,
    int? discount,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? discountPercent,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? dispatchedQuantity,

    /// <code>unitPrice</code>, or on a draft the product's current price per <code>unit</code>
    int? effectiveUnitPrice,
    String? id,
    int? line,
    String? productId,
    String? productName,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? remainingQuantity,
    String? sku,
    int? tax,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? taxRate,
    int? total,
    String? unit,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? unitFactor,

    /// the line's own price; on a confirmed order, the committed price
    int? unitPrice,
  }) = _OrderLineView;
  
  factory OrderLineView.fromJson(Map<String, Object?> json) => _$OrderLineViewFromJson(json);
}
