// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_line_request.freezed.dart';
part 'stock_line_request.g.dart';

@Freezed()
abstract class StockLineRequest with _$StockLineRequest {
  const factory StockLineRequest({
    required String productId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    required String quantity,

    /// any unit the product counts in; its base unit when omitted
    String? unit,
  }) = _StockLineRequest;
  
  factory StockLineRequest.fromJson(Map<String, Object?> json) => _$StockLineRequestFromJson(json);
}
