// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit_adjustment_request.freezed.dart';
part 'credit_adjustment_request.g.dart';

@Freezed()
abstract class CreditAdjustmentRequest with _$CreditAdjustmentRequest {
  const factory CreditAdjustmentRequest({
    int? amount,

    /// today when omitted
    String? date,
    String? invoiceId,
    String? note,

    /// one of {@link AdjustmentType AdjustmentType}; <code>WRITE_OFF</code> needs a note
    String? type,
  }) = _CreditAdjustmentRequest;
  
  factory CreditAdjustmentRequest.fromJson(Map<String, Object?> json) => _$CreditAdjustmentRequestFromJson(json);
}
