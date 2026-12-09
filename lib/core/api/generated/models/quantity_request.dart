// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'quantity_request.freezed.dart';
part 'quantity_request.g.dart';

@Freezed()
abstract class QuantityRequest with _$QuantityRequest {
  const factory QuantityRequest({
    String? orderLineId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
  }) = _QuantityRequest;
  
  factory QuantityRequest.fromJson(Map<String, Object?> json) => _$QuantityRequestFromJson(json);
}
