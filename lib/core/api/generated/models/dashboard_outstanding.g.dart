// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_outstanding.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardOutstanding _$DashboardOutstandingFromJson(Map<String, dynamic> json) => _DashboardOutstanding(
  overdue: json['overdue'] as String?,
  overdueInvoices: (json['overdueInvoices'] as num?)?.toInt(),
  total: json['total'] as String?,
);

Map<String, dynamic> _$DashboardOutstandingToJson(_DashboardOutstanding instance) => <String, dynamic>{
  'overdue': instance.overdue,
  'overdueInvoices': instance.overdueInvoices,
  'total': instance.total,
};
