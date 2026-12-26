// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_most_overdue.freezed.dart';
part 'dashboard_most_overdue.g.dart';

@Freezed()
abstract class DashboardMostOverdue with _$DashboardMostOverdue {
  const factory DashboardMostOverdue({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? amount,
    String? customerId,
    String? customerName,
  }) = _DashboardMostOverdue;

  factory DashboardMostOverdue.fromJson(Map<String, Object?> json) => _$DashboardMostOverdueFromJson(json);
}
