// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_item_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentItemView _$PaymentItemViewFromJson(Map<String, dynamic> json) => _PaymentItemView(
  allocatable: json['allocatable'] as bool?,
  allocatedAmount: (json['allocatedAmount'] as num?)?.toInt(),
  allocationStatus: json['allocationStatus'] == null
      ? null
      : PaymentItemViewAllocationStatus.fromJson(json['allocationStatus'] as String),
  amount: (json['amount'] as num?)?.toInt(),
  captureStatus: json['captureStatus'] == null
      ? null
      : PaymentItemViewCaptureStatus.fromJson(json['captureStatus'] as String),
  claimId: json['claimId'] as String?,
  claimNumber: json['claimNumber'] as String?,
  counterpartId: json['counterpartId'] as String?,
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  customer: json['customer'] == null
      ? null
      : PaymentFeedCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  date: json['date'] as String?,
  evidenceStatus: json['evidenceStatus'] == null
      ? null
      : PaymentItemViewEvidenceStatus.fromJson(json['evidenceStatus'] as String),
  id: json['id'] as String?,
  number: json['number'] as String?,
  paymentId: json['paymentId'] as String?,
  recordedByMembershipId: json['recordedByMembershipId'] as String?,
  reference: json['reference'] as String?,
  settlementStatus: json['settlementStatus'] == null
      ? null
      : PaymentItemViewSettlementStatus.fromJson(json['settlementStatus'] as String),
  source: json['source'] == null ? null : PaymentItemViewSource.fromJson(json['source'] as String),
  status: json['status'] as String?,
  unappliedAmount: (json['unappliedAmount'] as num?)?.toInt(),
);

Map<String, dynamic> _$PaymentItemViewToJson(_PaymentItemView instance) => <String, dynamic>{
  'allocatable': instance.allocatable,
  'allocatedAmount': instance.allocatedAmount,
  'allocationStatus': instance.allocationStatus,
  'amount': instance.amount,
  'captureStatus': instance.captureStatus,
  'claimId': instance.claimId,
  'claimNumber': instance.claimNumber,
  'counterpartId': instance.counterpartId,
  'createdAt': instance.createdAt?.toIso8601String(),
  'customer': instance.customer,
  'date': instance.date,
  'evidenceStatus': instance.evidenceStatus,
  'id': instance.id,
  'number': instance.number,
  'paymentId': instance.paymentId,
  'recordedByMembershipId': instance.recordedByMembershipId,
  'reference': instance.reference,
  'settlementStatus': instance.settlementStatus,
  'source': instance.source,
  'status': instance.status,
  'unappliedAmount': instance.unappliedAmount,
};
