// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_advance_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerAdvanceView _$CustomerAdvanceViewFromJson(Map<String, dynamic> json) => _CustomerAdvanceView(
  allocatedAmount: (json['allocatedAmount'] as num?)?.toInt(),
  amount: (json['amount'] as num?)?.toInt(),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  customer: json['customer'] == null ? null : AllocationCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  date: json['date'] as String?,
  id: json['id'] as String?,
  kind: json['kind'] == null ? null : CustomerAdvanceViewKind.fromJson(json['kind'] as String),
  number: json['number'] as String?,
  paymentId: json['paymentId'] as String?,
  type: json['type'] == null ? null : CustomerAdvanceViewType.fromJson(json['type'] as String),
  unappliedAmount: (json['unappliedAmount'] as num?)?.toInt(),
);

Map<String, dynamic> _$CustomerAdvanceViewToJson(_CustomerAdvanceView instance) => <String, dynamic>{
  'allocatedAmount': instance.allocatedAmount,
  'amount': instance.amount,
  'createdAt': instance.createdAt?.toIso8601String(),
  'customer': instance.customer,
  'date': instance.date,
  'id': instance.id,
  'kind': instance.kind,
  'number': instance.number,
  'paymentId': instance.paymentId,
  'type': instance.type,
  'unappliedAmount': instance.unappliedAmount,
};
