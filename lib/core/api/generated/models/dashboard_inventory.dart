// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dashboard_inventory.freezed.dart';
part 'dashboard_inventory.g.dart';

@Freezed()
abstract class DashboardInventory with _$DashboardInventory {
  const factory DashboardInventory({int? godowns, int? inStock, int? outOfStock}) = _DashboardInventory;

  factory DashboardInventory.fromJson(Map<String, Object?> json) => _$DashboardInventoryFromJson(json);
}
