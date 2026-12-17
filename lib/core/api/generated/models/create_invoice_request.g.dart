// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_invoice_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateInvoiceRequest _$CreateInvoiceRequestFromJson(Map<String, dynamic> json) => _CreateInvoiceRequest(
  customerId: json['customerId'] as String,
  charges: (json['charges'] as List<dynamic>?)
      ?.map((e) => InvoiceChargeRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  dueDate: json['dueDate'] as String?,
  invoiceDate: json['invoiceDate'] as String?,
  lines: (json['lines'] as List<dynamic>?)?.map((e) => IssueLineRequest.fromJson(e as Map<String, dynamic>)).toList(),
  note: json['note'] as String?,
);

Map<String, dynamic> _$CreateInvoiceRequestToJson(_CreateInvoiceRequest instance) => <String, dynamic>{
  'customerId': instance.customerId,
  'charges': instance.charges,
  'dueDate': instance.dueDate,
  'invoiceDate': instance.invoiceDate,
  'lines': instance.lines,
  'note': instance.note,
};
