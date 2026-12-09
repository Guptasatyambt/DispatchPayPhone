// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DispatchLineRequest _$DispatchLineRequestFromJson(Map<String, dynamic> json) =>
    _DispatchLineRequest(
      orderLineId: json['orderLineId'] as String?,
      productId: json['productId'] as String?,
      quantity: json['quantity'] as String?,
      unit: json['unit'] as String?,
    );

Map<String, dynamic> _$DispatchLineRequestToJson(
  _DispatchLineRequest instance,
) => <String, dynamic>{
  'orderLineId': instance.orderLineId,
  'productId': instance.productId,
  'quantity': instance.quantity,
  'unit': instance.unit,
};
