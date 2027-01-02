// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_line_batch_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnLineBatchView _$ReturnLineBatchViewFromJson(Map<String, dynamic> json) => _ReturnLineBatchView(
  baseQuantity: json['baseQuantity'] as String?,
  batchId: json['batchId'] as String?,
  batchNumber: json['batchNumber'] as String?,
  expiryDate: json['expiryDate'] as String?,
  restockedQuantity: json['restockedQuantity'] as String?,
);

Map<String, dynamic> _$ReturnLineBatchViewToJson(_ReturnLineBatchView instance) => <String, dynamic>{
  'baseQuantity': instance.baseQuantity,
  'batchId': instance.batchId,
  'batchNumber': instance.batchNumber,
  'expiryDate': instance.expiryDate,
  'restockedQuantity': instance.restockedQuantity,
};
