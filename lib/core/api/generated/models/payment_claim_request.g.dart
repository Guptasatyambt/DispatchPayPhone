// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_claim_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentClaimRequest _$PaymentClaimRequestFromJson(Map<String, dynamic> json) => _PaymentClaimRequest(
  amount: (json['amount'] as num?)?.toInt(),
  customerId: json['customerId'] as String?,
  invoices: (json['invoices'] as List<dynamic>?)
      ?.map((e) => ClaimedInvoiceRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  method: json['method'] as String?,
  note: json['note'] as String?,
  paidOn: json['paidOn'] as String?,
  reference: json['reference'] as String?,
);

Map<String, dynamic> _$PaymentClaimRequestToJson(_PaymentClaimRequest instance) => <String, dynamic>{
  'amount': instance.amount,
  'customerId': instance.customerId,
  'invoices': instance.invoices,
  'method': instance.method,
  'note': instance.note,
  'paidOn': instance.paidOn,
  'reference': instance.reference,
};
