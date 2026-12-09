// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'order_charge_view.freezed.dart';
part 'order_charge_view.g.dart';

@Freezed()
abstract class OrderChargeView with _$OrderChargeView {
  const factory OrderChargeView({
    int? amount,
    String? label,
  }) = _OrderChargeView;
  
  factory OrderChargeView.fromJson(Map<String, Object?> json) => _$OrderChargeViewFromJson(json);
}
