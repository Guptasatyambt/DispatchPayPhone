// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_charge_request.freezed.dart';
part 'order_charge_request.g.dart';

/// An untaxed extra charge such as freight; <code>amount</code> in paise.
@Freezed()
abstract class OrderChargeRequest with _$OrderChargeRequest {
  const factory OrderChargeRequest({
    int? amount,
    String? label,
  }) = _OrderChargeRequest;
  
  factory OrderChargeRequest.fromJson(Map<String, Object?> json) => _$OrderChargeRequestFromJson(json);
}
