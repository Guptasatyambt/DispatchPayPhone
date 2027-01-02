// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_line_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DispatchLineView _$DispatchLineViewFromJson(Map<String, dynamic> json) => _DispatchLineView(
  baseQuantity: json['baseQuantity'] as String?,
  baseUnit: json['baseUnit'] as String?,
  batches: (json['batches'] as List<dynamic>?)?.map((e) => LineBatchView.fromJson(e as Map<String, dynamic>)).toList(),
  id: json['id'] as String?,
  line: (json['line'] as num?)?.toInt(),
  orderLineId: json['orderLineId'] as String?,
  outstandingQuantity: json['outstandingQuantity'] as String?,
  productId: json['productId'] as String?,
  productName: json['productName'] as String?,
  quantity: json['quantity'] as String?,
  returnedQuantity: json['returnedQuantity'] as String?,
  reversedQuantity: json['reversedQuantity'] as String?,
  sku: json['sku'] as String?,
  unit: json['unit'] as String?,
  unitFactor: json['unitFactor'] as String?,
);

Map<String, dynamic> _$DispatchLineViewToJson(_DispatchLineView instance) => <String, dynamic>{
  'baseQuantity': instance.baseQuantity,
  'baseUnit': instance.baseUnit,
  'batches': instance.batches,
  'id': instance.id,
  'line': instance.line,
  'orderLineId': instance.orderLineId,
  'outstandingQuantity': instance.outstandingQuantity,
  'productId': instance.productId,
  'productName': instance.productName,
  'quantity': instance.quantity,
  'returnedQuantity': instance.returnedQuantity,
  'reversedQuantity': instance.reversedQuantity,
  'sku': instance.sku,
  'unit': instance.unit,
  'unitFactor': instance.unitFactor,
};
