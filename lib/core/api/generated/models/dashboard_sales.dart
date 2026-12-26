// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'dashboard_count.dart';
import 'dashboard_orders.dart';

part 'dashboard_sales.freezed.dart';
part 'dashboard_sales.g.dart';

@Freezed()
abstract class DashboardSales with _$DashboardSales {
  const factory DashboardSales({
    String? asOf,
    int? days,
    DashboardCount? dispatched,
    String? from,
    DashboardOrders? orders,
    DashboardCount? returns,
  }) = _DashboardSales;

  factory DashboardSales.fromJson(Map<String, Object?> json) => _$DashboardSalesFromJson(json);
}
