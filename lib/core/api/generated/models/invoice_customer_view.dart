// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_customer_view.freezed.dart';
part 'invoice_customer_view.g.dart';

@Freezed()
abstract class InvoiceCustomerView with _$InvoiceCustomerView {
  const factory InvoiceCustomerView({
    String? id,
    String? name,
  }) = _InvoiceCustomerView;
  
  factory InvoiceCustomerView.fromJson(Map<String, Object?> json) => _$InvoiceCustomerViewFromJson(json);
}
