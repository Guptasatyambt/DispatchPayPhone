// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_product_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateProductRequest _$CreateProductRequestFromJson(
  Map<String, dynamic> json,
) => _CreateProductRequest(
  baseUnit: json['baseUnit'] as String,
  name: json['name'] as String,
  sku: json['sku'] as String,
  brand: json['brand'] as String?,
  packSize: json['packSize'] as String?,
  price: (json['price'] as num?)?.toInt(),
);

Map<String, dynamic> _$CreateProductRequestToJson(
  _CreateProductRequest instance,
) => <String, dynamic>{
  'baseUnit': instance.baseUnit,
  'name': instance.name,
  'sku': instance.sku,
  'brand': instance.brand,
  'packSize': instance.packSize,
  'price': instance.price,
};
