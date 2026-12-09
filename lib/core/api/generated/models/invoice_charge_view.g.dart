// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_charge_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceChargeView _$InvoiceChargeViewFromJson(Map<String, dynamic> json) =>
    _InvoiceChargeView(
      amount: (json['amount'] as num?)?.toInt(),
      label: json['label'] as String?,
      type: json['type'] == null
          ? null
          : InvoiceChargeViewType.fromJson(json['type'] as String),
    );

Map<String, dynamic> _$InvoiceChargeViewToJson(_InvoiceChargeView instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'label': instance.label,
      'type': instance.type,
    };
