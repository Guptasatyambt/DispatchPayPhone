// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'order_charge_request.dart';
import 'order_line_request.dart';

part 'create_order_request.freezed.dart';
part 'create_order_request.g.dart';

@Freezed()
abstract class CreateOrderRequest with _$CreateOrderRequest {
  const factory CreateOrderRequest({
    required String customerId,
    required String godownId,
    required List<OrderLineRequest> lines,
    List<OrderChargeRequest>? charges,
    String? id,
    String? note,
    String? promisedDate,
    String? requestedDate,
  }) = _CreateOrderRequest;

  factory CreateOrderRequest.fromJson(Map<String, Object?> json) => _$CreateOrderRequestFromJson(json);
}
