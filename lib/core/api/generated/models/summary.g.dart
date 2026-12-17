// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Summary _$SummaryFromJson(Map<String, dynamic> json) => _Summary(
  asOf: json['asOf'] as String?,
  customersOwing: (json['customersOwing'] as num?)?.toInt(),
  openInvoices: (json['openInvoices'] as num?)?.toInt(),
  overdueAmount: (json['overdueAmount'] as num?)?.toInt(),
  overdueInvoices: (json['overdueInvoices'] as num?)?.toInt(),
  totalOutstanding: (json['totalOutstanding'] as num?)?.toInt(),
);

Map<String, dynamic> _$SummaryToJson(_Summary instance) => <String, dynamic>{
  'asOf': instance.asOf,
  'customersOwing': instance.customersOwing,
  'openInvoices': instance.openInvoices,
  'overdueAmount': instance.overdueAmount,
  'overdueInvoices': instance.overdueInvoices,
  'totalOutstanding': instance.totalOutstanding,
};
