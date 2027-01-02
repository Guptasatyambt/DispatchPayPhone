// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_batch_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductBatchView _$ProductBatchViewFromJson(Map<String, dynamic> json) => _ProductBatchView(
  batchNumber: json['batchNumber'] as String?,
  cost: json['cost'] == null ? null : BatchCost.fromJson(json['cost'] as Map<String, dynamic>),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  createdByMembershipId: json['createdByMembershipId'] as String?,
  expiryDate: json['expiryDate'] as String?,
  id: json['id'] as String?,
  manufactureDate: json['manufactureDate'] as String?,
  productId: json['productId'] as String?,
  updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
  version: (json['version'] as num?)?.toInt(),
  warnings: (json['warnings'] as List<dynamic>?)
      ?.map((e) => ProductWarning.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductBatchViewToJson(_ProductBatchView instance) => <String, dynamic>{
  'batchNumber': instance.batchNumber,
  'cost': instance.cost,
  'createdAt': instance.createdAt?.toIso8601String(),
  'createdByMembershipId': instance.createdByMembershipId,
  'expiryDate': instance.expiryDate,
  'id': instance.id,
  'manufactureDate': instance.manufactureDate,
  'productId': instance.productId,
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'version': instance.version,
  'warnings': instance.warnings,
};
