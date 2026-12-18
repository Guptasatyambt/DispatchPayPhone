// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_customer_payments.freezed.dart';
part 'dashboard_customer_payments.g.dart';

@Freezed()
abstract class DashboardCustomerPayments with _$DashboardCustomerPayments {
  const factory DashboardCustomerPayments({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? notDue,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? receivedInPeriod,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? totalOutstanding,
  }) = _DashboardCustomerPayments;

  factory DashboardCustomerPayments.fromJson(Map<String, Object?> json) => _$DashboardCustomerPaymentsFromJson(json);
}
