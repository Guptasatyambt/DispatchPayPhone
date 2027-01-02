// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'document_line_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DocumentLineView _$DocumentLineViewFromJson(Map<String, dynamic> json) => _DocumentLineView(
  balanceAfter: json['balanceAfter'] as String?,
  baseQuantity: json['baseQuantity'] as String?,
  baseUnit: json['baseUnit'] as String?,
  batch: json['batch'] == null ? null : BatchRef.fromJson(json['batch'] as Map<String, dynamic>),
  batchBalanceAfter: json['batchBalanceAfter'] as String?,
  line: (json['line'] as num?)?.toInt(),
  movementId: json['movementId'] as String?,
  productId: json['productId'] as String?,
  quantity: json['quantity'] as String?,
  sku: json['sku'] as String?,
  unit: json['unit'] as String?,
  unitFactor: json['unitFactor'] as String?,
);

Map<String, dynamic> _$DocumentLineViewToJson(_DocumentLineView instance) => <String, dynamic>{
  'balanceAfter': instance.balanceAfter,
  'baseQuantity': instance.baseQuantity,
  'baseUnit': instance.baseUnit,
  'batch': instance.batch,
  'batchBalanceAfter': instance.batchBalanceAfter,
  'line': instance.line,
  'movementId': instance.movementId,
  'productId': instance.productId,
  'quantity': instance.quantity,
  'sku': instance.sku,
  'unit': instance.unit,
  'unitFactor': instance.unitFactor,
};
