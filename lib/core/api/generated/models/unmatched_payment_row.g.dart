// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unmatched_payment_row.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UnmatchedPaymentRow _$UnmatchedPaymentRowFromJson(Map<String, dynamic> json) => _UnmatchedPaymentRow(
  amount: (json['amount'] as num?)?.toInt(),
  customerId: json['customerId'] as String?,
  customerName: json['customerName'] as String?,
  id: json['id'] as String?,
  kind: json['kind'] as String?,
  number: json['number'] as String?,
  receivedOn: json['receivedOn'] as String?,
  unappliedAmount: (json['unappliedAmount'] as num?)?.toInt(),
);

Map<String, dynamic> _$UnmatchedPaymentRowToJson(_UnmatchedPaymentRow instance) => <String, dynamic>{
  'amount': instance.amount,
  'customerId': instance.customerId,
  'customerName': instance.customerName,
  'id': instance.id,
  'kind': instance.kind,
  'number': instance.number,
  'receivedOn': instance.receivedOn,
  'unappliedAmount': instance.unappliedAmount,
};
