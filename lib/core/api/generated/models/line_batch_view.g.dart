// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'line_batch_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_LineBatchView _$LineBatchViewFromJson(Map<String, dynamic> json) => _LineBatchView(
  baseQuantity: json['baseQuantity'] as String?,
  batchId: json['batchId'] as String?,
  batchNumber: json['batchNumber'] as String?,
  expiryDate: json['expiryDate'] as String?,
  picked: json['picked'] as bool?,
  returnedQuantity: json['returnedQuantity'] as String?,
  reversedQuantity: json['reversedQuantity'] as String?,
);

Map<String, dynamic> _$LineBatchViewToJson(_LineBatchView instance) => <String, dynamic>{
  'baseQuantity': instance.baseQuantity,
  'batchId': instance.batchId,
  'batchNumber': instance.batchNumber,
  'expiryDate': instance.expiryDate,
  'picked': instance.picked,
  'returnedQuantity': instance.returnedQuantity,
  'reversedQuantity': instance.reversedQuantity,
};
