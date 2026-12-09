// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_note_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditNoteRequest _$CreditNoteRequestFromJson(Map<String, dynamic> json) =>
    _CreditNoteRequest(
      amount: (json['amount'] as num?)?.toInt(),
      customerId: json['customerId'] as String?,
      date: json['date'] as String?,
      invoiceId: json['invoiceId'] as String?,
      note: json['note'] as String?,
      reason: json['reason'] as String?,
      returnId: json['returnId'] as String?,
    );

Map<String, dynamic> _$CreditNoteRequestToJson(_CreditNoteRequest instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'customerId': instance.customerId,
      'date': instance.date,
      'invoiceId': instance.invoiceId,
      'note': instance.note,
      'reason': instance.reason,
      'returnId': instance.returnId,
    };
