// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_line_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderLineView _$OrderLineViewFromJson(Map<String, dynamic> json) =>
    _OrderLineView(
      amount: (json['amount'] as num?)?.toInt(),
      baseQuantity: json['baseQuantity'] as String?,
      baseUnit: json['baseUnit'] as String?,
      cancelledQuantity: json['cancelledQuantity'] as String?,
      discount: (json['discount'] as num?)?.toInt(),
      discountPercent: json['discountPercent'] as String?,
      dispatchedQuantity: json['dispatchedQuantity'] as String?,
      effectiveUnitPrice: (json['effectiveUnitPrice'] as num?)?.toInt(),
      id: json['id'] as String?,
      line: (json['line'] as num?)?.toInt(),
      productId: json['productId'] as String?,
      productName: json['productName'] as String?,
      quantity: json['quantity'] as String?,
      remainingQuantity: json['remainingQuantity'] as String?,
      sku: json['sku'] as String?,
      tax: (json['tax'] as num?)?.toInt(),
      taxRate: json['taxRate'] as String?,
      total: (json['total'] as num?)?.toInt(),
      unit: json['unit'] as String?,
      unitFactor: json['unitFactor'] as String?,
      unitPrice: (json['unitPrice'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OrderLineViewToJson(_OrderLineView instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'baseQuantity': instance.baseQuantity,
      'baseUnit': instance.baseUnit,
      'cancelledQuantity': instance.cancelledQuantity,
      'discount': instance.discount,
      'discountPercent': instance.discountPercent,
      'dispatchedQuantity': instance.dispatchedQuantity,
      'effectiveUnitPrice': instance.effectiveUnitPrice,
      'id': instance.id,
      'line': instance.line,
      'productId': instance.productId,
      'productName': instance.productName,
      'quantity': instance.quantity,
      'remainingQuantity': instance.remainingQuantity,
      'sku': instance.sku,
      'tax': instance.tax,
      'taxRate': instance.taxRate,
      'total': instance.total,
      'unit': instance.unit,
      'unitFactor': instance.unitFactor,
      'unitPrice': instance.unitPrice,
    };
