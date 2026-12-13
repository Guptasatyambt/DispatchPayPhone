// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settled_payment_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SettledPaymentView _$SettledPaymentViewFromJson(Map<String, dynamic> json) => _SettledPaymentView(
  allocatedAmount: (json['allocatedAmount'] as num?)?.toInt(),
  customerId: json['customerId'] as String?,
  id: json['id'] as String?,
  kind: json['kind'] == null ? null : SettledPaymentViewKind.fromJson(json['kind'] as String),
  number: json['number'] as String?,
  receivedOn: json['receivedOn'] as String?,
  status: json['status'] == null ? null : SettledPaymentViewStatus.fromJson(json['status'] as String),
);

Map<String, dynamic> _$SettledPaymentViewToJson(_SettledPaymentView instance) => <String, dynamic>{
  'allocatedAmount': instance.allocatedAmount,
  'customerId': instance.customerId,
  'id': instance.id,
  'kind': instance.kind,
  'number': instance.number,
  'receivedOn': instance.receivedOn,
  'status': instance.status,
};
