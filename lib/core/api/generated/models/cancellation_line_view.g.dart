// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cancellation_line_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CancellationLineView _$CancellationLineViewFromJson(
  Map<String, dynamic> json,
) => _CancellationLineView(
  baseQuantity: json['baseQuantity'] as String?,
  orderLineId: json['orderLineId'] as String?,
  quantity: json['quantity'] as String?,
  unit: json['unit'] as String?,
);

Map<String, dynamic> _$CancellationLineViewToJson(
  _CancellationLineView instance,
) => <String, dynamic>{
  'baseQuantity': instance.baseQuantity,
  'orderLineId': instance.orderLineId,
  'quantity': instance.quantity,
  'unit': instance.unit,
};
