// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_line_price_request.freezed.dart';
part 'invoice_line_price_request.g.dart';

/// Omitted fields leave the line's value unchanged; an unpriced line needs <code>unitPrice</code>.
@Freezed()
abstract class InvoiceLinePriceRequest with _$InvoiceLinePriceRequest {
  const factory InvoiceLinePriceRequest({
    required String invoiceLineId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? discountPercent,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? taxRate,
    int? unitPrice,
  }) = _InvoiceLinePriceRequest;

  factory InvoiceLinePriceRequest.fromJson(Map<String, Object?> json) => _$InvoiceLinePriceRequestFromJson(json);
}
