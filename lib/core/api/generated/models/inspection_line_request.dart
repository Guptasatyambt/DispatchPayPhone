// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'inspection_line_request.freezed.dart';
part 'inspection_line_request.g.dart';

@Freezed()
abstract class InspectionLineRequest with _$InspectionLineRequest {
  const factory InspectionLineRequest({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? restockQuantity,
    String? returnLineId,

    /// one of {@link WriteOffReason WriteOffReason}, for the quantity not restocked
    String? writeOffReason,
  }) = _InspectionLineRequest;
  
  factory InspectionLineRequest.fromJson(Map<String, Object?> json) => _$InspectionLineRequestFromJson(json);
}
