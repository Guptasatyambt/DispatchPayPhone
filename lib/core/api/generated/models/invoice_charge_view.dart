// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'invoice_charge_view_type.dart';

part 'invoice_charge_view.freezed.dart';
part 'invoice_charge_view.g.dart';

@Freezed()
abstract class InvoiceChargeView with _$InvoiceChargeView {
  const factory InvoiceChargeView({
    int? amount,
    String? label,
    InvoiceChargeViewType? type,
  }) = _InvoiceChargeView;
  
  factory InvoiceChargeView.fromJson(Map<String, Object?> json) => _$InvoiceChargeViewFromJson(json);
}
