// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocation_detail_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllocationDetailView _$AllocationDetailViewFromJson(Map<String, dynamic> json) => _AllocationDetailView(
  allocatedOn: json['allocatedOn'] as String?,
  amount: (json['amount'] as num?)?.toInt(),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  createdByMembershipId: json['createdByMembershipId'] as String?,
  customer: json['customer'] == null ? null : AllocationCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  decisionId: json['decisionId'] as String?,
  fromId: json['fromId'] as String?,
  fromType: json['fromType'] == null ? null : AllocationDetailViewFromType.fromJson(json['fromType'] as String),
  id: json['id'] as String?,
  invoiceId: json['invoiceId'] as String?,
  invoiceNumber: json['invoiceNumber'] as String?,
  kind: json['kind'] == null ? null : AllocationDetailViewKind.fromJson(json['kind'] as String),
  note: json['note'] as String?,
  number: json['number'] as String?,
  paymentId: json['paymentId'] as String?,
  reversal: json['reversal'] == null ? null : AllocationReversalView.fromJson(json['reversal'] as Map<String, dynamic>),
  source: json['source'] == null ? null : AllocationDetailViewSource.fromJson(json['source'] as String),
  status: json['status'] == null ? null : AllocationDetailViewStatus.fromJson(json['status'] as String),
);

Map<String, dynamic> _$AllocationDetailViewToJson(_AllocationDetailView instance) => <String, dynamic>{
  'allocatedOn': instance.allocatedOn,
  'amount': instance.amount,
  'createdAt': instance.createdAt?.toIso8601String(),
  'createdByMembershipId': instance.createdByMembershipId,
  'customer': instance.customer,
  'decisionId': instance.decisionId,
  'fromId': instance.fromId,
  'fromType': instance.fromType,
  'id': instance.id,
  'invoiceId': instance.invoiceId,
  'invoiceNumber': instance.invoiceNumber,
  'kind': instance.kind,
  'note': instance.note,
  'number': instance.number,
  'paymentId': instance.paymentId,
  'reversal': instance.reversal,
  'source': instance.source,
  'status': instance.status,
};
