// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'balance_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BalanceView _$BalanceViewFromJson(Map<String, dynamic> json) => _BalanceView(
  baseUnit: json['baseUnit'] as String?,
  godownId: json['godownId'] as String?,
  godownName: json['godownName'] as String?,
  productId: json['productId'] as String?,
  productName: json['productName'] as String?,
  productStatus: json['productStatus'] as String?,
  quantity: json['quantity'] as String?,
  sku: json['sku'] as String?,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$BalanceViewToJson(_BalanceView instance) =>
    <String, dynamic>{
      'baseUnit': instance.baseUnit,
      'godownId': instance.godownId,
      'godownName': instance.godownName,
      'productId': instance.productId,
      'productName': instance.productName,
      'productStatus': instance.productStatus,
      'quantity': instance.quantity,
      'sku': instance.sku,
      'updatedAt': instance.updatedAt?.toIso8601String(),
    };
