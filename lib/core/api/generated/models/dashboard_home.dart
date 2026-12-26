// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'dashboard_customer_payments.dart';
import 'dashboard_inventory.dart';
import 'dashboard_queues.dart';

part 'dashboard_home.freezed.dart';
part 'dashboard_home.g.dart';

@Freezed()
abstract class DashboardHome with _$DashboardHome {
  const factory DashboardHome({
    String? asOf,
    DashboardCustomerPayments? customerPayments,
    int? days,
    String? from,
    DashboardInventory? inventory,
    DashboardQueues? queues,
  }) = _DashboardHome;

  factory DashboardHome.fromJson(Map<String, Object?> json) => _$DashboardHomeFromJson(json);
}
