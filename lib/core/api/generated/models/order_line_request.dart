// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_line_request.freezed.dart';
part 'order_line_request.g.dart';

@Freezed()
abstract class OrderLineRequest with _$OrderLineRequest {
  const factory OrderLineRequest({
    required String productId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    required String quantity,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? discountPercent,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? taxRate,

    /// any unit the product counts in; its base unit when omitted
    String? unit,

    /// paise per <code>unit</code>; the product's price applies at confirmation when omitted
    int? unitPrice,
  }) = _OrderLineRequest;
  
  factory OrderLineRequest.fromJson(Map<String, Object?> json) => _$OrderLineRequestFromJson(json);
}
