// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_feed_customer_view.freezed.dart';
part 'payment_feed_customer_view.g.dart';

@Freezed()
abstract class PaymentFeedCustomerView with _$PaymentFeedCustomerView {
  const factory PaymentFeedCustomerView({String? id, String? name}) = _PaymentFeedCustomerView;

  factory PaymentFeedCustomerView.fromJson(Map<String, Object?> json) => _$PaymentFeedCustomerViewFromJson(json);
}
