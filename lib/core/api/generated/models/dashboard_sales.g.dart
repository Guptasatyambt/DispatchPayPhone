// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_sales.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardSales _$DashboardSalesFromJson(Map<String, dynamic> json) => _DashboardSales(
  asOf: json['asOf'] as String?,
  days: (json['days'] as num?)?.toInt(),
  dispatched: json['dispatched'] == null ? null : DashboardCount.fromJson(json['dispatched'] as Map<String, dynamic>),
  from: json['from'] as String?,
  orders: json['orders'] == null ? null : DashboardOrders.fromJson(json['orders'] as Map<String, dynamic>),
  returns: json['returns'] == null ? null : DashboardCount.fromJson(json['returns'] as Map<String, dynamic>),
);

Map<String, dynamic> _$DashboardSalesToJson(_DashboardSales instance) => <String, dynamic>{
  'asOf': instance.asOf,
  'days': instance.days,
  'dispatched': instance.dispatched,
  'from': instance.from,
  'orders': instance.orders,
  'returns': instance.returns,
};
