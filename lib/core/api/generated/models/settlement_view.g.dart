// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'settlement_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SettlementView _$SettlementViewFromJson(Map<String, dynamic> json) => _SettlementView(
  allocatedAmount: (json['allocatedAmount'] as num?)?.toInt(),
  allocations: (json['allocations'] as List<dynamic>?)
      ?.map((e) => AllocationView.fromJson(e as Map<String, dynamic>))
      .toList(),
  customerId: json['customerId'] as String?,
  kind: json['kind'] == null ? null : SettlementViewKind.fromJson(json['kind'] as String),
  number: json['number'] as String?,
  paymentId: json['paymentId'] as String?,
  receivedOn: json['receivedOn'] as String?,
  status: json['status'] == null ? null : SettlementViewStatus.fromJson(json['status'] as String),
);

Map<String, dynamic> _$SettlementViewToJson(_SettlementView instance) => <String, dynamic>{
  'allocatedAmount': instance.allocatedAmount,
  'allocations': instance.allocations,
  'customerId': instance.customerId,
  'kind': instance.kind,
  'number': instance.number,
  'paymentId': instance.paymentId,
  'receivedOn': instance.receivedOn,
  'status': instance.status,
};
