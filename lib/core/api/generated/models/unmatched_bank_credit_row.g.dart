// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unmatched_bank_credit_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UnmatchedBankCreditRow _$UnmatchedBankCreditRowFromJson(Map<String, dynamic> json) => _UnmatchedBankCreditRow(
  amount: (json['amount'] as num?)?.toInt(),
  id: json['id'] as String?,
  number: json['number'] as String?,
  reference: json['reference'] as String?,
  status: json['status'] as String?,
  txnDate: json['txnDate'] as String?,
);

Map<String, dynamic> _$UnmatchedBankCreditRowToJson(_UnmatchedBankCreditRow instance) => <String, dynamic>{
  'amount': instance.amount,
  'id': instance.id,
  'number': instance.number,
  'reference': instance.reference,
  'status': instance.status,
  'txnDate': instance.txnDate,
};
