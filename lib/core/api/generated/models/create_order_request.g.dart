// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_order_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateOrderRequest _$CreateOrderRequestFromJson(Map<String, dynamic> json) =>
    _CreateOrderRequest(
      customerId: json['customerId'] as String,
      godownId: json['godownId'] as String,
      lines: (json['lines'] as List<dynamic>)
          .map((e) => OrderLineRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      charges: (json['charges'] as List<dynamic>?)
          ?.map((e) => OrderChargeRequest.fromJson(e as Map<String, dynamic>))
          .toList(),
      note: json['note'] as String?,
      promisedDate: json['promisedDate'] as String?,
      requestedDate: json['requestedDate'] as String?,
    );

Map<String, dynamic> _$CreateOrderRequestToJson(_CreateOrderRequest instance) =>
    <String, dynamic>{
      'customerId': instance.customerId,
      'godownId': instance.godownId,
      'lines': instance.lines,
      'charges': instance.charges,
      'note': instance.note,
      'promisedDate': instance.promisedDate,
      'requestedDate': instance.requestedDate,
    };
