// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_inventory.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardInventory _$DashboardInventoryFromJson(Map<String, dynamic> json) => _DashboardInventory(
  godowns: (json['godowns'] as num?)?.toInt(),
  inStock: (json['inStock'] as num?)?.toInt(),
  outOfStock: (json['outOfStock'] as num?)?.toInt(),
);

Map<String, dynamic> _$DashboardInventoryToJson(_DashboardInventory instance) => <String, dynamic>{
  'godowns': instance.godowns,
  'inStock': instance.inStock,
  'outOfStock': instance.outOfStock,
};
