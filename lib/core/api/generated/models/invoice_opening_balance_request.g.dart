// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invoice_opening_balance_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvoiceOpeningBalanceRequest _$InvoiceOpeningBalanceRequestFromJson(
  Map<String, dynamic> json,
) => _InvoiceOpeningBalanceRequest(
  amount: (json['amount'] as num).toInt(),
  asOfDate: json['asOfDate'] as String,
);

Map<String, dynamic> _$InvoiceOpeningBalanceRequestToJson(
  _InvoiceOpeningBalanceRequest instance,
) => <String, dynamic>{
  'amount': instance.amount,
  'asOfDate': instance.asOfDate,
};
