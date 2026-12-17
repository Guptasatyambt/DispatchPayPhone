// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'aging_amounts.dart';
import 'aging_customer_row.dart';

part 'aging.freezed.dart';
part 'aging.g.dart';

@Freezed()
abstract class Aging with _$Aging {
  const factory Aging({String? asOf, List<AgingCustomerRow>? customers, AgingAmounts? total}) = _Aging;

  factory Aging.fromJson(Map<String, Object?> json) => _$AgingFromJson(json);
}
