// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stock_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StockLineRequest _$StockLineRequestFromJson(Map<String, dynamic> json) => _StockLineRequest(
  productId: json['productId'] as String,
  quantity: json['quantity'] as String,
  batchNumber: json['batchNumber'] as String?,
  buyingPrice: (json['buyingPrice'] as num?)?.toInt(),
  expiryDate: json['expiryDate'] as String?,
  manufactureDate: json['manufactureDate'] as String?,
  unit: json['unit'] as String?,
);

Map<String, dynamic> _$StockLineRequestToJson(_StockLineRequest instance) => <String, dynamic>{
  'productId': instance.productId,
  'quantity': instance.quantity,
  'batchNumber': instance.batchNumber,
  'buyingPrice': instance.buyingPrice,
  'expiryDate': instance.expiryDate,
  'manufactureDate': instance.manufactureDate,
  'unit': instance.unit,
};
