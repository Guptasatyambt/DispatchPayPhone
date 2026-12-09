// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'product_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ProductSummary _$ProductSummaryFromJson(Map<String, dynamic> json) =>
    _ProductSummary(
      baseUnit: json['baseUnit'] as String?,
      brand: json['brand'] as String?,
      id: json['id'] as String?,
      matchedAliases: (json['matchedAliases'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
      name: json['name'] as String?,
      packSize: json['packSize'] as String?,
      price: (json['price'] as num?)?.toInt(),
      sku: json['sku'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$ProductSummaryToJson(_ProductSummary instance) =>
    <String, dynamic>{
      'baseUnit': instance.baseUnit,
      'brand': instance.brand,
      'id': instance.id,
      'matchedAliases': instance.matchedAliases,
      'name': instance.name,
      'packSize': instance.packSize,
      'price': instance.price,
      'sku': instance.sku,
      'status': instance.status,
    };
