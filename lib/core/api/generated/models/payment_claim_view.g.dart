// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'payment_claim_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PaymentClaimView _$PaymentClaimViewFromJson(Map<String, dynamic> json) => _PaymentClaimView(
  amount: (json['amount'] as num?)?.toInt(),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  customer: json['customer'] == null
      ? null
      : PaymentClaimCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  id: json['id'] as String?,
  invoices: (json['invoices'] as List<dynamic>?)
      ?.map((e) => ClaimInvoiceView.fromJson(e as Map<String, dynamic>))
      .toList(),
  method: json['method'] == null ? null : PaymentClaimViewMethod.fromJson(json['method'] as String),
  note: json['note'] as String?,
  number: json['number'] as String?,
  paidOn: json['paidOn'] as String?,
  proofs: (json['proofs'] as List<dynamic>?)?.map((e) => ProofView.fromJson(e as Map<String, dynamic>)).toList(),
  reference: json['reference'] as String?,
  status: json['status'] == null ? null : PaymentClaimViewStatus.fromJson(json['status'] as String),
  submittedByMembershipId: json['submittedByMembershipId'] as String?,
  version: (json['version'] as num?)?.toInt(),
  withdrawalNote: json['withdrawalNote'] as String?,
  withdrawnAt: json['withdrawnAt'] == null ? null : DateTime.parse(json['withdrawnAt'] as String),
  withdrawnByMembershipId: json['withdrawnByMembershipId'] as String?,
);

Map<String, dynamic> _$PaymentClaimViewToJson(_PaymentClaimView instance) => <String, dynamic>{
  'amount': instance.amount,
  'createdAt': instance.createdAt?.toIso8601String(),
  'customer': instance.customer,
  'id': instance.id,
  'invoices': instance.invoices,
  'method': instance.method,
  'note': instance.note,
  'number': instance.number,
  'paidOn': instance.paidOn,
  'proofs': instance.proofs,
  'reference': instance.reference,
  'status': instance.status,
  'submittedByMembershipId': instance.submittedByMembershipId,
  'version': instance.version,
  'withdrawalNote': instance.withdrawalNote,
  'withdrawnAt': instance.withdrawnAt?.toIso8601String(),
  'withdrawnByMembershipId': instance.withdrawnByMembershipId,
};
