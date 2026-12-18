// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_count.freezed.dart';
part 'dashboard_count.g.dart';

@Freezed()
abstract class DashboardCount with _$DashboardCount {
  const factory DashboardCount({int? current, int? previous}) = _DashboardCount;

  factory DashboardCount.fromJson(Map<String, Object?> json) => _$DashboardCountFromJson(json);
}
