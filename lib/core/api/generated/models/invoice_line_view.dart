// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_line_view.freezed.dart';
part 'invoice_line_view.g.dart';

/// A line of an invoice DispatchPay issued. Quantities in <code>unit</code> except <code>baseQuantity</code>;.
///  money in paise per <code>unit</code>, <code>null</code> while unpriced.
@Freezed()
abstract class InvoiceLineView with _$InvoiceLineView {
  const factory InvoiceLineView({
    int? amount,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    String? baseUnit,
    int? discountAmount,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? discountPercent,

    /// the dispatch line it bills; <code>null</code> on an invoice entered by hand
    String? dispatchLineId,
    String? id,
    int? line,
    String? productId,
    String? productName,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
    String? sku,
    int? taxAmount,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? taxRate,
    int? totalAmount,
    String? unit,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? unitFactor,
    int? unitPrice,
  }) = _InvoiceLineView;

  factory InvoiceLineView.fromJson(Map<String, Object?> json) => _$InvoiceLineViewFromJson(json);
}
