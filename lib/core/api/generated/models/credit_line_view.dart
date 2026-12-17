// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit_line_view.freezed.dart';
part 'credit_line_view.g.dart';

/// A returned line a <code>RETURN</code> credit note pays back: <code>quantity</code> in <code>unit</code> as.
///  returned; <code>unitPrice</code> paise per <code>priceUnit</code> (the invoice line's unit).
@Freezed()
abstract class CreditLineView with _$CreditLineView {
  const factory CreditLineView({
    int? amount,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    int? discountAmount,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? discountPercent,
    String? id,
    String? invoiceLineId,
    int? line,
    String? priceUnit,
    String? productId,
    String? productName,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
    String? returnLineId,
    String? sku,
    int? taxAmount,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? taxRate,
    int? totalAmount,
    String? unit,
    int? unitPrice,
  }) = _CreditLineView;

  factory CreditLineView.fromJson(Map<String, Object?> json) => _$CreditLineViewFromJson(json);
}
