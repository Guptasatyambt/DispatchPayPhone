// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_customer_payments.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardCustomerPayments _$DashboardCustomerPaymentsFromJson(Map<String, dynamic> json) => _DashboardCustomerPayments(
  notDue: json['notDue'] as String?,
  receivedInPeriod: json['receivedInPeriod'] as String?,
  totalOutstanding: json['totalOutstanding'] as String?,
);

Map<String, dynamic> _$DashboardCustomerPaymentsToJson(_DashboardCustomerPayments instance) => <String, dynamic>{
  'notDue': instance.notDue,
  'receivedInPeriod': instance.receivedInPeriod,
  'totalOutstanding': instance.totalOutstanding,
};
