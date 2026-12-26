// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'dashboard_most_overdue.dart';
import 'dashboard_outstanding.dart';
import 'dashboard_received.dart';

part 'dashboard_payments.freezed.dart';
part 'dashboard_payments.g.dart';

@Freezed()
abstract class DashboardPayments with _$DashboardPayments {
  const factory DashboardPayments({
    String? asOf,
    int? days,
    String? from,
    DashboardMostOverdue? mostOverdue,
    DashboardOutstanding? outstanding,
    DashboardReceived? received,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? unappliedTotal,
  }) = _DashboardPayments;

  factory DashboardPayments.fromJson(Map<String, Object?> json) => _$DashboardPaymentsFromJson(json);
}
