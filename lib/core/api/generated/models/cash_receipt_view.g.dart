// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_receipt_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CashReceiptView _$CashReceiptViewFromJson(Map<String, dynamic> json) => _CashReceiptView(
  allocatedAmount: (json['allocatedAmount'] as num?)?.toInt(),
  allocations: (json['allocations'] as List<dynamic>?)
      ?.map((e) => AllocationView.fromJson(e as Map<String, dynamic>))
      .toList(),
  amount: (json['amount'] as num?)?.toInt(),
  claimId: json['claimId'] as String?,
  claimNumber: json['claimNumber'] as String?,
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  customer: json['customer'] == null
      ? null
      : CashReceiptCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  id: json['id'] as String?,
  note: json['note'] as String?,
  number: json['number'] as String?,
  receivedByMembershipId: json['receivedByMembershipId'] as String?,
  receivedOn: json['receivedOn'] as String?,
  reversal: json['reversal'] == null
      ? null
      : CashReceiptReversalView.fromJson(json['reversal'] as Map<String, dynamic>),
  status: json['status'] == null ? null : CashReceiptViewStatus.fromJson(json['status'] as String),
  unappliedAmount: (json['unappliedAmount'] as num?)?.toInt(),
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$CashReceiptViewToJson(_CashReceiptView instance) => <String, dynamic>{
  'allocatedAmount': instance.allocatedAmount,
  'allocations': instance.allocations,
  'amount': instance.amount,
  'claimId': instance.claimId,
  'claimNumber': instance.claimNumber,
  'createdAt': instance.createdAt?.toIso8601String(),
  'customer': instance.customer,
  'id': instance.id,
  'note': instance.note,
  'number': instance.number,
  'receivedByMembershipId': instance.receivedByMembershipId,
  'receivedOn': instance.receivedOn,
  'reversal': instance.reversal,
  'status': instance.status,
  'unappliedAmount': instance.unappliedAmount,
  'version': instance.version,
};
