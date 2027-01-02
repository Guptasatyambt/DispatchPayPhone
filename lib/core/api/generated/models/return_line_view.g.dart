// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'return_line_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReturnLineView _$ReturnLineViewFromJson(Map<String, dynamic> json) => _ReturnLineView(
  baseQuantity: json['baseQuantity'] as String?,
  baseUnit: json['baseUnit'] as String?,
  batches: (json['batches'] as List<dynamic>?)
      ?.map((e) => ReturnLineBatchView.fromJson(e as Map<String, dynamic>))
      .toList(),
  dispatchLineId: json['dispatchLineId'] as String?,
  id: json['id'] as String?,
  line: (json['line'] as num?)?.toInt(),
  productId: json['productId'] as String?,
  productName: json['productName'] as String?,
  quantity: json['quantity'] as String?,
  restockedQuantity: json['restockedQuantity'] as String?,
  sku: json['sku'] as String?,
  unit: json['unit'] as String?,
  unitFactor: json['unitFactor'] as String?,
  writeOffReason: json['writeOffReason'] == null
      ? null
      : ReturnLineViewWriteOffReason.fromJson(json['writeOffReason'] as String),
  writtenOffQuantity: json['writtenOffQuantity'] as String?,
);

Map<String, dynamic> _$ReturnLineViewToJson(_ReturnLineView instance) => <String, dynamic>{
  'baseQuantity': instance.baseQuantity,
  'baseUnit': instance.baseUnit,
  'batches': instance.batches,
  'dispatchLineId': instance.dispatchLineId,
  'id': instance.id,
  'line': instance.line,
  'productId': instance.productId,
  'productName': instance.productName,
  'quantity': instance.quantity,
  'restockedQuantity': instance.restockedQuantity,
  'sku': instance.sku,
  'unit': instance.unit,
  'unitFactor': instance.unitFactor,
  'writeOffReason': instance.writeOffReason,
  'writtenOffQuantity': instance.writtenOffQuantity,
};
