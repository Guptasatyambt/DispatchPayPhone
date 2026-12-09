// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'conversion_request.freezed.dart';
part 'conversion_request.g.dart';

@Freezed()
abstract class ConversionRequest with _$ConversionRequest {
  const factory ConversionRequest({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    required String factor,
    required String unit,
  }) = _ConversionRequest;
  
  factory ConversionRequest.fromJson(Map<String, Object?> json) => _$ConversionRequestFromJson(json);
}
