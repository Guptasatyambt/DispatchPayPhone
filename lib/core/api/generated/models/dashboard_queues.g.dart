// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_queues.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardQueues _$DashboardQueuesFromJson(Map<String, dynamic> json) => _DashboardQueues(
  dispatchesPending: (json['dispatchesPending'] as num?)?.toInt(),
  invoicesDue: (json['invoicesDue'] as num?)?.toInt(),
  ordersToConfirm: (json['ordersToConfirm'] as num?)?.toInt(),
  overdueInvoices: (json['overdueInvoices'] as num?)?.toInt(),
  pricePending: (json['pricePending'] as num?)?.toInt(),
  returnsToInspect: (json['returnsToInspect'] as num?)?.toInt(),
);

Map<String, dynamic> _$DashboardQueuesToJson(_DashboardQueues instance) => <String, dynamic>{
  'dispatchesPending': instance.dispatchesPending,
  'invoicesDue': instance.invoicesDue,
  'ordersToConfirm': instance.ordersToConfirm,
  'overdueInvoices': instance.overdueInvoices,
  'pricePending': instance.pricePending,
  'returnsToInspect': instance.returnsToInspect,
};
