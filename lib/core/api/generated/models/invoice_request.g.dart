// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceRequest _$InvoiceRequestFromJson(Map<String, dynamic> json) =>
    _InvoiceRequest(
      charges: (json['charges'] as List<dynamic>?)
          ?.map((e) => InvoiceChargeRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      discountAmount: (json['discountAmount'] as num?)?.toInt(),
      dueDate: json['dueDate'] as String?,
      goodsAmount: (json['goodsAmount'] as num?)?.toInt(),
      invoiceDate: json['invoiceDate'] as String?,
      note: json['note'] as String?,
      number: json['number'] as String?,
    );

Map<String, dynamic> _$InvoiceRequestToJson(_InvoiceRequest instance) =>
    <String, dynamic>{
      'charges': instance.charges,
      'discountAmount': instance.discountAmount,
      'dueDate': instance.dueDate,
      'goodsAmount': instance.goodsAmount,
      'invoiceDate': instance.invoiceDate,
      'note': instance.note,
      'number': instance.number,
    };
