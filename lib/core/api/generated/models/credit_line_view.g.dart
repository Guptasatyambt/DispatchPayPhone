// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_line_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditLineView _$CreditLineViewFromJson(Map<String, dynamic> json) => _CreditLineView(
  amount: (json['amount'] as num?)?.toInt(),
  baseQuantity: json['baseQuantity'] as String?,
  discountAmount: (json['discountAmount'] as num?)?.toInt(),
  discountPercent: json['discountPercent'] as String?,
  id: json['id'] as String?,
  invoiceLineId: json['invoiceLineId'] as String?,
  line: (json['line'] as num?)?.toInt(),
  priceUnit: json['priceUnit'] as String?,
  productId: json['productId'] as String?,
  productName: json['productName'] as String?,
  quantity: json['quantity'] as String?,
  returnLineId: json['returnLineId'] as String?,
  sku: json['sku'] as String?,
  taxAmount: (json['taxAmount'] as num?)?.toInt(),
  taxRate: json['taxRate'] as String?,
  totalAmount: (json['totalAmount'] as num?)?.toInt(),
  unit: json['unit'] as String?,
  unitPrice: (json['unitPrice'] as num?)?.toInt(),
);

Map<String, dynamic> _$CreditLineViewToJson(_CreditLineView instance) => <String, dynamic>{
  'amount': instance.amount,
  'baseQuantity': instance.baseQuantity,
  'discountAmount': instance.discountAmount,
  'discountPercent': instance.discountPercent,
  'id': instance.id,
  'invoiceLineId': instance.invoiceLineId,
  'line': instance.line,
  'priceUnit': instance.priceUnit,
  'productId': instance.productId,
  'productName': instance.productName,
  'quantity': instance.quantity,
  'returnLineId': instance.returnLineId,
  'sku': instance.sku,
  'taxAmount': instance.taxAmount,
  'taxRate': instance.taxRate,
  'totalAmount': instance.totalAmount,
  'unit': instance.unit,
  'unitPrice': instance.unitPrice,
};
