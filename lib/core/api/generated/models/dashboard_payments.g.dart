// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_payments.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardPayments _$DashboardPaymentsFromJson(Map<String, dynamic> json) => _DashboardPayments(
  asOf: json['asOf'] as String?,
  days: (json['days'] as num?)?.toInt(),
  from: json['from'] as String?,
  mostOverdue: json['mostOverdue'] == null
      ? null
      : DashboardMostOverdue.fromJson(json['mostOverdue'] as Map<String, dynamic>),
  outstanding: json['outstanding'] == null
      ? null
      : DashboardOutstanding.fromJson(json['outstanding'] as Map<String, dynamic>),
  received: json['received'] == null ? null : DashboardReceived.fromJson(json['received'] as Map<String, dynamic>),
  unappliedTotal: json['unappliedTotal'] as String?,
);

Map<String, dynamic> _$DashboardPaymentsToJson(_DashboardPayments instance) => <String, dynamic>{
  'asOf': instance.asOf,
  'days': instance.days,
  'from': instance.from,
  'mostOverdue': instance.mostOverdue,
  'outstanding': instance.outstanding,
  'received': instance.received,
  'unappliedTotal': instance.unappliedTotal,
};
