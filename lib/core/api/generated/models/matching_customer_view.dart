// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'matching_customer_view.freezed.dart';
part 'matching_customer_view.g.dart';

@Freezed()
abstract class MatchingCustomerView with _$MatchingCustomerView {
  const factory MatchingCustomerView({String? id, String? name}) = _MatchingCustomerView;

  factory MatchingCustomerView.fromJson(Map<String, Object?> json) => _$MatchingCustomerViewFromJson(json);
}
