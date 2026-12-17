// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'price_invoice_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PriceInvoiceRequest _$PriceInvoiceRequestFromJson(Map<String, dynamic> json) => _PriceInvoiceRequest(
  version: (json['version'] as num).toInt(),
  charges: (json['charges'] as List<dynamic>?)
      ?.map((e) => InvoiceChargeRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  dueDate: json['dueDate'] as String?,
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => InvoiceLinePriceRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  note: json['note'] as String?,
);

Map<String, dynamic> _$PriceInvoiceRequestToJson(_PriceInvoiceRequest instance) => <String, dynamic>{
  'version': instance.version,
  'charges': instance.charges,
  'dueDate': instance.dueDate,
  'lines': instance.lines,
  'note': instance.note,
};
