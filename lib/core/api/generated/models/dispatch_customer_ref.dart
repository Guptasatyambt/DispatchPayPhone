// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dispatch_customer_ref.freezed.dart';
part 'dispatch_customer_ref.g.dart';

@Freezed()
abstract class DispatchCustomerRef with _$DispatchCustomerRef {
  const factory DispatchCustomerRef({
    String? id,
    String? name,
  }) = _DispatchCustomerRef;
  
  factory DispatchCustomerRef.fromJson(Map<String, Object?> json) => _$DispatchCustomerRefFromJson(json);
}
