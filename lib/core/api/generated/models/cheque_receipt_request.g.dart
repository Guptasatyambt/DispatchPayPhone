// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cheque_receipt_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChequeReceiptRequest _$ChequeReceiptRequestFromJson(Map<String, dynamic> json) => _ChequeReceiptRequest(
  amount: (json['amount'] as num?)?.toInt(),
  bankName: json['bankName'] as String?,
  branch: json['branch'] as String?,
  chequeDate: json['chequeDate'] as String?,
  chequeNumber: json['chequeNumber'] as String?,
  claimId: json['claimId'] as String?,
  customerId: json['customerId'] as String?,
  note: json['note'] as String?,
  receivedOn: json['receivedOn'] as String?,
);

Map<String, dynamic> _$ChequeReceiptRequestToJson(_ChequeReceiptRequest instance) => <String, dynamic>{
  'amount': instance.amount,
  'bankName': instance.bankName,
  'branch': instance.branch,
  'chequeDate': instance.chequeDate,
  'chequeNumber': instance.chequeNumber,
  'claimId': instance.claimId,
  'customerId': instance.customerId,
  'note': instance.note,
  'receivedOn': instance.receivedOn,
};
