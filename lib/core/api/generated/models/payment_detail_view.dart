// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_item_view.dart';
import 'settlement_view.dart';

part 'payment_detail_view.freezed.dart';
part 'payment_detail_view.g.dart';

@Freezed()
abstract class PaymentDetailView with _$PaymentDetailView {
  const factory PaymentDetailView({PaymentItemView? item, List<SettlementView>? settlements}) = _PaymentDetailView;

  factory PaymentDetailView.fromJson(Map<String, Object?> json) => _$PaymentDetailViewFromJson(json);
}
