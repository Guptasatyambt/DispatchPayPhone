// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_line_price_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceLinePriceRequest _$InvoiceLinePriceRequestFromJson(Map<String, dynamic> json) => _InvoiceLinePriceRequest(
  invoiceLineId: json['invoiceLineId'] as String,
  discountPercent: json['discountPercent'] as String?,
  taxRate: json['taxRate'] as String?,
  unitPrice: (json['unitPrice'] as num?)?.toInt(),
);

Map<String, dynamic> _$InvoiceLinePriceRequestToJson(_InvoiceLinePriceRequest instance) => <String, dynamic>{
  'invoiceLineId': instance.invoiceLineId,
  'discountPercent': instance.discountPercent,
  'taxRate': instance.taxRate,
  'unitPrice': instance.unitPrice,
};
