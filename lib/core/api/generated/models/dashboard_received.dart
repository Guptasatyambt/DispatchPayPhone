// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'dashboard_daily_amount.dart';

part 'dashboard_received.freezed.dart';
part 'dashboard_received.g.dart';

@Freezed()
abstract class DashboardReceived with _$DashboardReceived {
  const factory DashboardReceived({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? current,
    List<DashboardDailyAmount>? daily,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? previous,
  }) = _DashboardReceived;

  factory DashboardReceived.fromJson(Map<String, Object?> json) => _$DashboardReceivedFromJson(json);
}
