// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'issue_line_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_IssueLineRequest _$IssueLineRequestFromJson(Map<String, dynamic> json) => _IssueLineRequest(
  productId: json['productId'] as String,
  quantity: json['quantity'] as String,
  discountPercent: json['discountPercent'] as String?,
  taxRate: json['taxRate'] as String?,
  unit: json['unit'] as String?,
  unitPrice: (json['unitPrice'] as num?)?.toInt(),
);

Map<String, dynamic> _$IssueLineRequestToJson(_IssueLineRequest instance) => <String, dynamic>{
  'productId': instance.productId,
  'quantity': instance.quantity,
  'discountPercent': instance.discountPercent,
  'taxRate': instance.taxRate,
  'unit': instance.unit,
  'unitPrice': instance.unitPrice,
};
