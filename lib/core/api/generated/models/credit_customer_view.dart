// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit_customer_view.freezed.dart';
part 'credit_customer_view.g.dart';

@Freezed()
abstract class CreditCustomerView with _$CreditCustomerView {
  const factory CreditCustomerView({
    String? id,
    String? name,
  }) = _CreditCustomerView;
  
  factory CreditCustomerView.fromJson(Map<String, Object?> json) => _$CreditCustomerViewFromJson(json);
}
