// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocation_outcome_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllocationOutcomeView _$AllocationOutcomeViewFromJson(Map<String, dynamic> json) => _AllocationOutcomeView(
  allocatedAmount: (json['allocatedAmount'] as num?)?.toInt(),
  allocations: (json['allocations'] as List<dynamic>?)
      ?.map((e) => AllocationDetailView.fromJson(e as Map<String, dynamic>))
      .toList(),
  amount: (json['amount'] as num?)?.toInt(),
  customer: json['customer'] == null ? null : AllocationCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  fromType: json['fromType'] == null ? null : AllocationOutcomeViewFromType.fromJson(json['fromType'] as String),
  id: json['id'] as String?,
  kind: json['kind'] == null ? null : AllocationOutcomeViewKind.fromJson(json['kind'] as String),
  number: json['number'] as String?,
  paymentId: json['paymentId'] as String?,
  unappliedAmount: (json['unappliedAmount'] as num?)?.toInt(),
);

Map<String, dynamic> _$AllocationOutcomeViewToJson(_AllocationOutcomeView instance) => <String, dynamic>{
  'allocatedAmount': instance.allocatedAmount,
  'allocations': instance.allocations,
  'amount': instance.amount,
  'customer': instance.customer,
  'fromType': instance.fromType,
  'id': instance.id,
  'kind': instance.kind,
  'number': instance.number,
  'paymentId': instance.paymentId,
  'unappliedAmount': instance.unappliedAmount,
};
