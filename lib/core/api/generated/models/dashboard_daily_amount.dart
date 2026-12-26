// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_daily_amount.freezed.dart';
part 'dashboard_daily_amount.g.dart';

@Freezed()
abstract class DashboardDailyAmount with _$DashboardDailyAmount {
  const factory DashboardDailyAmount({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? amount,
    String? date,
  }) = _DashboardDailyAmount;

  factory DashboardDailyAmount.fromJson(Map<String, Object?> json) => _$DashboardDailyAmountFromJson(json);
}
