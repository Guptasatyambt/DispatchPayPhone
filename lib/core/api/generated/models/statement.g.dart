// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statement.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Statement _$StatementFromJson(Map<String, dynamic> json) => _Statement(
  closingBalance: (json['closingBalance'] as num?)?.toInt(),
  customerId: json['customerId'] as String?,
  customerName: json['customerName'] as String?,
  entries: (json['entries'] as List<dynamic>?)
      ?.map((e) => StatementEntry.fromJson(e as Map<String, dynamic>))
      .toList(),
  from: json['from'] as String?,
  openingBalance: (json['openingBalance'] as num?)?.toInt(),
  to: json['to'] as String?,
  totalCredit: (json['totalCredit'] as num?)?.toInt(),
  totalDebit: (json['totalDebit'] as num?)?.toInt(),
);

Map<String, dynamic> _$StatementToJson(_Statement instance) =>
    <String, dynamic>{
      'closingBalance': instance.closingBalance,
      'customerId': instance.customerId,
      'customerName': instance.customerName,
      'entries': instance.entries,
      'from': instance.from,
      'openingBalance': instance.openingBalance,
      'to': instance.to,
      'totalCredit': instance.totalCredit,
      'totalDebit': instance.totalDebit,
    };
