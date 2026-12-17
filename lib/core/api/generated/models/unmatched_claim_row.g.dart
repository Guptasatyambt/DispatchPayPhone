// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unmatched_claim_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UnmatchedClaimRow _$UnmatchedClaimRowFromJson(Map<String, dynamic> json) => _UnmatchedClaimRow(
  amount: (json['amount'] as num?)?.toInt(),
  customerId: json['customerId'] as String?,
  customerName: json['customerName'] as String?,
  id: json['id'] as String?,
  method: json['method'] as String?,
  number: json['number'] as String?,
  paidOn: json['paidOn'] as String?,
  reference: json['reference'] as String?,
);

Map<String, dynamic> _$UnmatchedClaimRowToJson(_UnmatchedClaimRow instance) => <String, dynamic>{
  'amount': instance.amount,
  'customerId': instance.customerId,
  'customerName': instance.customerName,
  'id': instance.id,
  'method': instance.method,
  'number': instance.number,
  'paidOn': instance.paidOn,
  'reference': instance.reference,
};
