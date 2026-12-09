// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statement_entry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatementEntry _$StatementEntryFromJson(Map<String, dynamic> json) =>
    _StatementEntry(
      balance: (json['balance'] as num?)?.toInt(),
      credit: (json['credit'] as num?)?.toInt(),
      date: json['date'] as String?,
      debit: (json['debit'] as num?)?.toInt(),
      id: json['id'] as String?,
      number: json['number'] as String?,
      type: json['type'] as String?,
    );

Map<String, dynamic> _$StatementEntryToJson(_StatementEntry instance) =>
    <String, dynamic>{
      'balance': instance.balance,
      'credit': instance.credit,
      'date': instance.date,
      'debit': instance.debit,
      'id': instance.id,
      'number': instance.number,
      'type': instance.type,
    };
