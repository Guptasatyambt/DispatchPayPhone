// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'opening_balance.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OpeningBalance _$OpeningBalanceFromJson(Map<String, dynamic> json) =>
    _OpeningBalance(
      amount: (json['amount'] as num?)?.toInt(),
      asOfDate: json['asOfDate'] as String?,
    );

Map<String, dynamic> _$OpeningBalanceToJson(_OpeningBalance instance) =>
    <String, dynamic>{'amount': instance.amount, 'asOfDate': instance.asOfDate};
