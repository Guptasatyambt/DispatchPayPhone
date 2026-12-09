// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'link_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LinkRequest _$LinkRequestFromJson(Map<String, dynamic> json) => _LinkRequest(
  invoice: json['invoice'] == null
      ? null
      : InvoiceRequest.fromJson(json['invoice'] as Map<String, dynamic>),
  invoiceId: json['invoiceId'] as String?,
);

Map<String, dynamic> _$LinkRequestToJson(_LinkRequest instance) =>
    <String, dynamic>{
      'invoice': instance.invoice,
      'invoiceId': instance.invoiceId,
    };
