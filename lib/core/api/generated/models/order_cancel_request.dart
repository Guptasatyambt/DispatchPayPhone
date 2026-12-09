// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'quantity_request.dart';

part 'order_cancel_request.freezed.dart';
part 'order_cancel_request.g.dart';

@Freezed()
abstract class OrderCancelRequest with _$OrderCancelRequest {
  const factory OrderCancelRequest({
    /// quantities to cancel; every remaining quantity when omitted (the only choice for a draft)
    List<QuantityRequest>? lines,
    String? note,

    /// one of {@link CancellationReason CancellationReason}; <code>OTHER</code> needs a note
    String? reason,
  }) = _OrderCancelRequest;
  
  factory OrderCancelRequest.fromJson(Map<String, Object?> json) => _$OrderCancelRequestFromJson(json);
}
