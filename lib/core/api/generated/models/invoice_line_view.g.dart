// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_line_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceLineView _$InvoiceLineViewFromJson(Map<String, dynamic> json) => _InvoiceLineView(
  amount: (json['amount'] as num?)?.toInt(),
  baseQuantity: json['baseQuantity'] as String?,
  baseUnit: json['baseUnit'] as String?,
  discountAmount: (json['discountAmount'] as num?)?.toInt(),
  discountPercent: json['discountPercent'] as String?,
  dispatchLineId: json['dispatchLineId'] as String?,
  id: json['id'] as String?,
  line: (json['line'] as num?)?.toInt(),
  productId: json['productId'] as String?,
  productName: json['productName'] as String?,
  quantity: json['quantity'] as String?,
  sku: json['sku'] as String?,
  taxAmount: (json['taxAmount'] as num?)?.toInt(),
  taxRate: json['taxRate'] as String?,
  totalAmount: (json['totalAmount'] as num?)?.toInt(),
  unit: json['unit'] as String?,
  unitFactor: json['unitFactor'] as String?,
  unitPrice: (json['unitPrice'] as num?)?.toInt(),
);

Map<String, dynamic> _$InvoiceLineViewToJson(_InvoiceLineView instance) => <String, dynamic>{
  'amount': instance.amount,
  'baseQuantity': instance.baseQuantity,
  'baseUnit': instance.baseUnit,
  'discountAmount': instance.discountAmount,
  'discountPercent': instance.discountPercent,
  'dispatchLineId': instance.dispatchLineId,
  'id': instance.id,
  'line': instance.line,
  'productId': instance.productId,
  'productName': instance.productName,
  'quantity': instance.quantity,
  'sku': instance.sku,
  'taxAmount': instance.taxAmount,
  'taxRate': instance.taxRate,
  'totalAmount': instance.totalAmount,
  'unit': instance.unit,
  'unitFactor': instance.unitFactor,
  'unitPrice': instance.unitPrice,
};
