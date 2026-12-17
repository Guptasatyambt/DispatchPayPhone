// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aging_customer_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AgingCustomerRow _$AgingCustomerRowFromJson(Map<String, dynamic> json) => _AgingCustomerRow(
  amounts: json['amounts'] == null ? null : AgingAmounts.fromJson(json['amounts'] as Map<String, dynamic>),
  customerId: json['customerId'] as String?,
  customerName: json['customerName'] as String?,
  openInvoices: (json['openInvoices'] as num?)?.toInt(),
);

Map<String, dynamic> _$AgingCustomerRowToJson(_AgingCustomerRow instance) => <String, dynamic>{
  'amounts': instance.amounts,
  'customerId': instance.customerId,
  'customerName': instance.customerName,
  'openInvoices': instance.openInvoices,
};
