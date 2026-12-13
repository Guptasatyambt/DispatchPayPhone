// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claimed_invoice_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClaimedInvoiceRequest _$ClaimedInvoiceRequestFromJson(Map<String, dynamic> json) =>
    _ClaimedInvoiceRequest(amount: (json['amount'] as num?)?.toInt(), invoiceId: json['invoiceId'] as String?);

Map<String, dynamic> _$ClaimedInvoiceRequestToJson(_ClaimedInvoiceRequest instance) => <String, dynamic>{
  'amount': instance.amount,
  'invoiceId': instance.invoiceId,
};
