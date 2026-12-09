// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_adjustment_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditAdjustmentRequest _$CreditAdjustmentRequestFromJson(
  Map<String, dynamic> json,
) => _CreditAdjustmentRequest(
  amount: (json['amount'] as num?)?.toInt(),
  date: json['date'] as String?,
  invoiceId: json['invoiceId'] as String?,
  note: json['note'] as String?,
  type: json['type'] as String?,
);

Map<String, dynamic> _$CreditAdjustmentRequestToJson(
  _CreditAdjustmentRequest instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'date': instance.date,
  'invoiceId': instance.invoiceId,
  'note': instance.note,
  'type': instance.type,
};
