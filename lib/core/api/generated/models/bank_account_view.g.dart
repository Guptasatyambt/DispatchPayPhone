// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_account_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BankAccountView _$BankAccountViewFromJson(Map<String, dynamic> json) => _BankAccountView(
  accountLast4: json['accountLast4'] as String?,
  archived: json['archived'] as bool?,
  bankName: json['bankName'] as String?,
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  id: json['id'] as String?,
  name: json['name'] as String?,
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$BankAccountViewToJson(_BankAccountView instance) => <String, dynamic>{
  'accountLast4': instance.accountLast4,
  'archived': instance.archived,
  'bankName': instance.bankName,
  'createdAt': instance.createdAt?.toIso8601String(),
  'id': instance.id,
  'name': instance.name,
  'version': instance.version,
};
