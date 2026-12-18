// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_outstanding.freezed.dart';
part 'dashboard_outstanding.g.dart';

@Freezed()
abstract class DashboardOutstanding with _$DashboardOutstanding {
  const factory DashboardOutstanding({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? overdue,
    int? overdueInvoices,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? total,
  }) = _DashboardOutstanding;

  factory DashboardOutstanding.fromJson(Map<String, Object?> json) => _$DashboardOutstandingFromJson(json);
}
