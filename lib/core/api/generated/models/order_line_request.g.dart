// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderLineRequest _$OrderLineRequestFromJson(Map<String, dynamic> json) =>
    _OrderLineRequest(
      productId: json['productId'] as String,
      quantity: json['quantity'] as String,
      discountPercent: json['discountPercent'] as String?,
      taxRate: json['taxRate'] as String?,
      unit: json['unit'] as String?,
      unitPrice: (json['unitPrice'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OrderLineRequestToJson(_OrderLineRequest instance) =>
    <String, dynamic>{
      'productId': instance.productId,
      'quantity': instance.quantity,
      'discountPercent': instance.discountPercent,
      'taxRate': instance.taxRate,
      'unit': instance.unit,
      'unitPrice': instance.unitPrice,
    };
