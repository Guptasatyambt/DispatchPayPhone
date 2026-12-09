// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'quantity_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_QuantityRequest _$QuantityRequestFromJson(Map<String, dynamic> json) =>
    _QuantityRequest(
      orderLineId: json['orderLineId'] as String?,
      quantity: json['quantity'] as String?,
    );

Map<String, dynamic> _$QuantityRequestToJson(_QuantityRequest instance) =>
    <String, dynamic>{
      'orderLineId': instance.orderLineId,
      'quantity': instance.quantity,
    };
