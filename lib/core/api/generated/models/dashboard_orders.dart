// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_orders.freezed.dart';
part 'dashboard_orders.g.dart';

@Freezed()
abstract class DashboardOrders with _$DashboardOrders {
  const factory DashboardOrders({
    int? current,
    int? previous,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? previousValue,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? value,
  }) = _DashboardOrders;

  factory DashboardOrders.fromJson(Map<String, Object?> json) => _$DashboardOrdersFromJson(json);
}
