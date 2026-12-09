// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_confirm_request.freezed.dart';
part 'order_confirm_request.g.dart';

@Freezed()
abstract class OrderConfirmRequest with _$OrderConfirmRequest {
  const factory OrderConfirmRequest({
    required int version,
  }) = _OrderConfirmRequest;
  
  factory OrderConfirmRequest.fromJson(Map<String, Object?> json) => _$OrderConfirmRequestFromJson(json);
}
