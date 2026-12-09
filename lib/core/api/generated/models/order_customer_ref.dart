// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_customer_ref.freezed.dart';
part 'order_customer_ref.g.dart';

@Freezed()
abstract class OrderCustomerRef with _$OrderCustomerRef {
  const factory OrderCustomerRef({
    String? id,
    String? name,
  }) = _OrderCustomerRef;
  
  factory OrderCustomerRef.fromJson(Map<String, Object?> json) => _$OrderCustomerRefFromJson(json);
}
