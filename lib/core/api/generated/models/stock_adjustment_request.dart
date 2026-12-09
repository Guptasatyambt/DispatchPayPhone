// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'stock_line_request.dart';

part 'stock_adjustment_request.freezed.dart';
part 'stock_adjustment_request.g.dart';

@Freezed()
abstract class StockAdjustmentRequest with _$StockAdjustmentRequest {
  const factory StockAdjustmentRequest({
    required String godownId,
    required List<StockLineRequest> lines,

    /// one of {@link AdjustmentReason AdjustmentReason}; <code>OTHER</code> needs a note
    required String reason,
    String? note,
  }) = _StockAdjustmentRequest;
  
  factory StockAdjustmentRequest.fromJson(Map<String, Object?> json) => _$StockAdjustmentRequestFromJson(json);
}
