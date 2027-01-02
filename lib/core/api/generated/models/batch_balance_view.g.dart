// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'batch_balance_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BatchBalanceView _$BatchBalanceViewFromJson(Map<String, dynamic> json) => _BatchBalanceView(
  baseUnit: json['baseUnit'] as String?,
  batch: json['batch'] == null ? null : BatchRef.fromJson(json['batch'] as Map<String, dynamic>),
  godownId: json['godownId'] as String?,
  godownName: json['godownName'] as String?,
  productId: json['productId'] as String?,
  productName: json['productName'] as String?,
  quantity: json['quantity'] as String?,
  sku: json['sku'] as String?,
  updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$BatchBalanceViewToJson(_BatchBalanceView instance) => <String, dynamic>{
  'baseUnit': instance.baseUnit,
  'batch': instance.batch,
  'godownId': instance.godownId,
  'godownName': instance.godownName,
  'productId': instance.productId,
  'productName': instance.productName,
  'quantity': instance.quantity,
  'sku': instance.sku,
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
