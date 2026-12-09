// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'customer_opening_balance_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CustomerOpeningBalanceRequest _$CustomerOpeningBalanceRequestFromJson(
  Map<String, dynamic> json,
) => _CustomerOpeningBalanceRequest(
  amount: (json['amount'] as num).toInt(),
  asOfDate: json['asOfDate'] as String,
);

Map<String, dynamic> _$CustomerOpeningBalanceRequestToJson(
  _CustomerOpeningBalanceRequest instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'asOfDate': instance.asOfDate,
};
