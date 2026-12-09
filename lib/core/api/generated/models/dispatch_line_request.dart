// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dispatch_line_request.freezed.dart';
part 'dispatch_line_request.g.dart';

/// A direct line (<code>productId</code>, <code>quantity</code>, optional <code>unit</code>) or a line of an.
///  order's dispatch (<code>orderLineId</code> and <code>quantity</code> in the order line's unit).
@Freezed()
abstract class DispatchLineRequest with _$DispatchLineRequest {
  const factory DispatchLineRequest({
    String? orderLineId,
    String? productId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
    String? unit,
  }) = _DispatchLineRequest;
  
  factory DispatchLineRequest.fromJson(Map<String, Object?> json) => _$DispatchLineRequestFromJson(json);
}
