// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_queues.freezed.dart';
part 'dashboard_queues.g.dart';

@Freezed()
abstract class DashboardQueues with _$DashboardQueues {
  const factory DashboardQueues({
    int? dispatchesPending,
    int? invoicesDue,
    int? ordersToConfirm,
    int? overdueInvoices,
    int? pricePending,
    int? returnsToInspect,
  }) = _DashboardQueues;

  factory DashboardQueues.fromJson(Map<String, Object?> json) => _$DashboardQueuesFromJson(json);
}
