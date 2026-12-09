// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'reverse_line_request.freezed.dart';
part 'reverse_line_request.g.dart';

@Freezed()
abstract class ReverseLineRequest with _$ReverseLineRequest {
  const factory ReverseLineRequest({
    String? dispatchLineId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
  }) = _ReverseLineRequest;
  
  factory ReverseLineRequest.fromJson(Map<String, Object?> json) => _$ReverseLineRequestFromJson(json);
}
