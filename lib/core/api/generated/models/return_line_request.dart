// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_line_request.freezed.dart';
part 'return_line_request.g.dart';

@Freezed()
abstract class ReturnLineRequest with _$ReturnLineRequest {
  const factory ReturnLineRequest({
    String? dispatchLineId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
  }) = _ReturnLineRequest;
  
  factory ReturnLineRequest.fromJson(Map<String, Object?> json) => _$ReturnLineRequestFromJson(json);
}
