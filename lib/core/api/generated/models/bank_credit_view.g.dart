// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_credit_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BankCreditView _$BankCreditViewFromJson(Map<String, dynamic> json) => _BankCreditView(
  amount: (json['amount'] as num?)?.toInt(),
  bankAccount: json['bankAccount'] == null
      ? null
      : BankCreditAccountView.fromJson(json['bankAccount'] as Map<String, dynamic>),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  customer: json['customer'] == null ? null : BankCreditCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  description: json['description'] as String?,
  duplicateOfId: json['duplicateOfId'] as String?,
  id: json['id'] as String?,
  importId: json['importId'] as String?,
  number: json['number'] as String?,
  paymentId: json['paymentId'] as String?,
  payments: (json['payments'] as List<dynamic>?)
      ?.map((e) => SettledPaymentView.fromJson(e as Map<String, dynamic>))
      .toList(),
  reference: json['reference'] as String?,
  reviewNote: json['reviewNote'] as String?,
  reviewReason: json['reviewReason'] as String?,
  reviewedAt: json['reviewedAt'] == null ? null : DateTime.parse(json['reviewedAt'] as String),
  reviewedByMembershipId: json['reviewedByMembershipId'] as String?,
  status: json['status'] == null ? null : BankCreditViewStatus.fromJson(json['status'] as String),
  txnDate: json['txnDate'] as String?,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$BankCreditViewToJson(_BankCreditView instance) => <String, dynamic>{
  'amount': instance.amount,
  'bankAccount': instance.bankAccount,
  'createdAt': instance.createdAt?.toIso8601String(),
  'customer': instance.customer,
  'description': instance.description,
  'duplicateOfId': instance.duplicateOfId,
  'id': instance.id,
  'importId': instance.importId,
  'number': instance.number,
  'paymentId': instance.paymentId,
  'payments': instance.payments,
  'reference': instance.reference,
  'reviewNote': instance.reviewNote,
  'reviewReason': instance.reviewReason,
  'reviewedAt': instance.reviewedAt?.toIso8601String(),
  'reviewedByMembershipId': instance.reviewedByMembershipId,
  'status': instance.status,
  'txnDate': instance.txnDate,
  'version': instance.version,
};
