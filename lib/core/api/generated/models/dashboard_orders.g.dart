// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_orders.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardOrders _$DashboardOrdersFromJson(Map<String, dynamic> json) => _DashboardOrders(
  current: (json['current'] as num?)?.toInt(),
  previous: (json['previous'] as num?)?.toInt(),
  previousValue: json['previousValue'] as String?,
  value: json['value'] as String?,
);

Map<String, dynamic> _$DashboardOrdersToJson(_DashboardOrders instance) => <String, dynamic>{
  'current': instance.current,
  'previous': instance.previous,
  'previousValue': instance.previousValue,
  'value': instance.value,
};
