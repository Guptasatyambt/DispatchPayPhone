// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_suggestion.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceSuggestion _$InvoiceSuggestionFromJson(Map<String, dynamic> json) =>
    _InvoiceSuggestion(
      discountAmount: (json['discountAmount'] as num?)?.toInt(),
      dispatchId: json['dispatchId'] as String?,
      dispatchNumber: json['dispatchNumber'] as String?,
      goodsAmount: (json['goodsAmount'] as num?)?.toInt(),
      linkedInvoices: (json['linkedInvoices'] as List<dynamic>?)
          ?.map((e) => InvoiceSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      orderId: json['orderId'] as String?,
      taxAmount: (json['taxAmount'] as num?)?.toInt(),
    );

Map<String, dynamic> _$InvoiceSuggestionToJson(_InvoiceSuggestion instance) =>
    <String, dynamic>{
      'discountAmount': instance.discountAmount,
      'dispatchId': instance.dispatchId,
      'dispatchNumber': instance.dispatchNumber,
      'goodsAmount': instance.goodsAmount,
      'linkedInvoices': instance.linkedInvoices,
      'orderId': instance.orderId,
      'taxAmount': instance.taxAmount,
    };
