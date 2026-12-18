// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_home.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardHome _$DashboardHomeFromJson(Map<String, dynamic> json) => _DashboardHome(
  asOf: json['asOf'] as String?,
  customerPayments: json['customerPayments'] == null
      ? null
      : DashboardCustomerPayments.fromJson(json['customerPayments'] as Map<String, dynamic>),
  days: (json['days'] as num?)?.toInt(),
  from: json['from'] as String?,
  inventory: json['inventory'] == null ? null : DashboardInventory.fromJson(json['inventory'] as Map<String, dynamic>),
  queues: json['queues'] == null ? null : DashboardQueues.fromJson(json['queues'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DashboardHomeToJson(_DashboardHome instance) => <String, dynamic>{
  'asOf': instance.asOf,
  'customerPayments': instance.customerPayments,
  'days': instance.days,
  'from': instance.from,
  'inventory': instance.inventory,
  'queues': instance.queues,
};
