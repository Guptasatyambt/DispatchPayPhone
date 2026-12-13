// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_account_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BankAccountRequest _$BankAccountRequestFromJson(Map<String, dynamic> json) => _BankAccountRequest(
  accountLast4: json['accountLast4'] as String?,
  bankName: json['bankName'] as String?,
  name: json['name'] as String?,
);

Map<String, dynamic> _$BankAccountRequestToJson(_BankAccountRequest instance) => <String, dynamic>{
  'accountLast4': instance.accountLast4,
  'bankName': instance.bankName,
  'name': instance.name,
};
