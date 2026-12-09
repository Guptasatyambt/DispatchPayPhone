// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_charge_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderChargeView _$OrderChargeViewFromJson(Map<String, dynamic> json) =>
    _OrderChargeView(
      amount: (json['amount'] as num?)?.toInt(),
      label: json['label'] as String?,
    );

Map<String, dynamic> _$OrderChargeViewToJson(_OrderChargeView instance) =>
    <String, dynamic>{'amount': instance.amount, 'label': instance.label};
