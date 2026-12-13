// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_receipt_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CashReceiptRequest _$CashReceiptRequestFromJson(Map<String, dynamic> json) => _CashReceiptRequest(
  allocations: (json['allocations'] as List<dynamic>?)
      ?.map((e) => AllocationRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  amount: (json['amount'] as num?)?.toInt(),
  claimId: json['claimId'] as String?,
  customerId: json['customerId'] as String?,
  note: json['note'] as String?,
  receivedOn: json['receivedOn'] as String?,
);

Map<String, dynamic> _$CashReceiptRequestToJson(_CashReceiptRequest instance) => <String, dynamic>{
  'allocations': instance.allocations,
  'amount': instance.amount,
  'claimId': instance.claimId,
  'customerId': instance.customerId,
  'note': instance.note,
  'receivedOn': instance.receivedOn,
};
