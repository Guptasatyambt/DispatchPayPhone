// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'credit_ref.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreditRef _$CreditRefFromJson(Map<String, dynamic> json) => _CreditRef(
  amount: (json['amount'] as num?)?.toInt(),
  date: json['date'] as String?,
  id: json['id'] as String?,
  kind: json['kind'] as String?,
  number: json['number'] as String?,
  status: json['status'] == null
      ? null
      : CreditRefStatus.fromJson(json['status'] as String),
  type: json['type'] as String?,
);

Map<String, dynamic> _$CreditRefToJson(_CreditRef instance) =>
    <String, dynamic>{
      'amount': instance.amount,
      'date': instance.date,
      'id': instance.id,
      'kind': instance.kind,
      'number': instance.number,
      'status': instance.status,
      'type': instance.type,
    };
