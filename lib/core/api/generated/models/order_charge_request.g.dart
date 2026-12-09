// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_charge_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderChargeRequest _$OrderChargeRequestFromJson(Map<String, dynamic> json) =>
    _OrderChargeRequest(
      amount: (json['amount'] as num?)?.toInt(),
      label: json['label'] as String?,
    );

Map<String, dynamic> _$OrderChargeRequestToJson(_OrderChargeRequest instance) =>
    <String, dynamic>{'amount': instance.amount, 'label': instance.label};
