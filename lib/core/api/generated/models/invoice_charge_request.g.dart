// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_charge_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceChargeRequest _$InvoiceChargeRequestFromJson(
  Map<String, dynamic> json,
) => _InvoiceChargeRequest(
  amount: (json['amount'] as num?)?.toInt(),
  label: json['label'] as String?,
  type: json['type'] as String?,
);

Map<String, dynamic> _$InvoiceChargeRequestToJson(
  _InvoiceChargeRequest instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'label': instance.label,
  'type': instance.type,
};
