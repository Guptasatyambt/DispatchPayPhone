// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateProductRequest _$CreateProductRequestFromJson(Map<String, dynamic> json) => _CreateProductRequest(
  baseUnit: json['baseUnit'] as String,
  name: json['name'] as String,
  sku: json['sku'] as String,
  batchTracked: json['batchTracked'] as bool?,
  brand: json['brand'] as String?,
  buyingPrice: (json['buyingPrice'] as num?)?.toInt(),
  packSize: json['packSize'] as String?,
  price: (json['price'] as num?)?.toInt(),
);

Map<String, dynamic> _$CreateProductRequestToJson(_CreateProductRequest instance) => <String, dynamic>{
  'baseUnit': instance.baseUnit,
  'name': instance.name,
  'sku': instance.sku,
  'batchTracked': instance.batchTracked,
  'brand': instance.brand,
  'buyingPrice': instance.buyingPrice,
  'packSize': instance.packSize,
  'price': instance.price,
};
