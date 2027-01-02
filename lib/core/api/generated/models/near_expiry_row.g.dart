// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'near_expiry_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NearExpiryRow _$NearExpiryRowFromJson(Map<String, dynamic> json) => _NearExpiryRow(
  baseUnit: json['baseUnit'] as String?,
  batchId: json['batchId'] as String?,
  batchNumber: json['batchNumber'] as String?,
  daysToExpiry: (json['daysToExpiry'] as num?)?.toInt(),
  expiryDate: json['expiryDate'] as String?,
  godownId: json['godownId'] as String?,
  godownName: json['godownName'] as String?,
  manufactureDate: json['manufactureDate'] as String?,
  productId: json['productId'] as String?,
  productName: json['productName'] as String?,
  quantity: json['quantity'] as String?,
  sku: json['sku'] as String?,
  status: json['status'] == null ? null : NearExpiryRowStatus.fromJson(json['status'] as String),
  value: (json['value'] as num?)?.toInt(),
);

Map<String, dynamic> _$NearExpiryRowToJson(_NearExpiryRow instance) => <String, dynamic>{
  'baseUnit': instance.baseUnit,
  'batchId': instance.batchId,
  'batchNumber': instance.batchNumber,
  'daysToExpiry': instance.daysToExpiry,
  'expiryDate': instance.expiryDate,
  'godownId': instance.godownId,
  'godownName': instance.godownName,
  'manufactureDate': instance.manufactureDate,
  'productId': instance.productId,
  'productName': instance.productName,
  'quantity': instance.quantity,
  'sku': instance.sku,
  'status': instance.status,
  'value': instance.value,
};
