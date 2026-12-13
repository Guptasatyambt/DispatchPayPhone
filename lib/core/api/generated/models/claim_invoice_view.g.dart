// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'claim_invoice_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClaimInvoiceView _$ClaimInvoiceViewFromJson(Map<String, dynamic> json) => _ClaimInvoiceView(
  amount: (json['amount'] as num?)?.toInt(),
  invoiceId: json['invoiceId'] as String?,
  invoiceNumber: json['invoiceNumber'] as String?,
);

Map<String, dynamic> _$ClaimInvoiceViewToJson(_ClaimInvoiceView instance) => <String, dynamic>{
  'amount': instance.amount,
  'invoiceId': instance.invoiceId,
  'invoiceNumber': instance.invoiceNumber,
};
