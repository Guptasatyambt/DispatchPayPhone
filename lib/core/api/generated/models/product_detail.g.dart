// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductDetail _$ProductDetailFromJson(Map<String, dynamic> json) => _ProductDetail(
  aliases: (json['aliases'] as List<dynamic>?)
      ?.map((e) => ProductAliasView.fromJson(e as Map<String, dynamic>))
      .toList(),
  baseUnit: json['baseUnit'] as String?,
  batchTracked: json['batchTracked'] as bool?,
  brand: json['brand'] as String?,
  conversions: (json['conversions'] as List<dynamic>?)
      ?.map((e) => ConversionView.fromJson(e as Map<String, dynamic>))
      .toList(),
  cost: json['cost'] == null ? null : ProductCost.fromJson(json['cost'] as Map<String, dynamic>),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  id: json['id'] as String?,
  name: json['name'] as String?,
  packSize: json['packSize'] as String?,
  price: (json['price'] as num?)?.toInt(),
  sku: json['sku'] as String?,
  status: json['status'] as String?,
  updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
  version: (json['version'] as num?)?.toInt(),
  warnings: (json['warnings'] as List<dynamic>?)
      ?.map((e) => ProductWarning.fromJson(e as Map<String, dynamic>))
      .toList(),
);

Map<String, dynamic> _$ProductDetailToJson(_ProductDetail instance) => <String, dynamic>{
  'aliases': instance.aliases,
  'baseUnit': instance.baseUnit,
  'batchTracked': instance.batchTracked,
  'brand': instance.brand,
  'conversions': instance.conversions,
  'cost': instance.cost,
  'createdAt': instance.createdAt?.toIso8601String(),
  'id': instance.id,
  'name': instance.name,
  'packSize': instance.packSize,
  'price': instance.price,
  'sku': instance.sku,
  'status': instance.status,
  'updatedAt': instance.updatedAt?.toIso8601String(),
  'version': instance.version,
  'warnings': instance.warnings,
};
