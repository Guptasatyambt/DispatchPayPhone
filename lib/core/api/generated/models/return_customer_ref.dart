// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_customer_ref.freezed.dart';
part 'return_customer_ref.g.dart';

@Freezed()
abstract class ReturnCustomerRef with _$ReturnCustomerRef {
  const factory ReturnCustomerRef({
    String? id,
    String? name,
  }) = _ReturnCustomerRef;
  
  factory ReturnCustomerRef.fromJson(Map<String, Object?> json) => _$ReturnCustomerRefFromJson(json);
}
