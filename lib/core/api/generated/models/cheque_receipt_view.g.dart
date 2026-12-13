// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cheque_receipt_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChequeReceiptView _$ChequeReceiptViewFromJson(Map<String, dynamic> json) => _ChequeReceiptView(
  allocatedAmount: (json['allocatedAmount'] as num?)?.toInt(),
  amount: (json['amount'] as num?)?.toInt(),
  bankName: json['bankName'] as String?,
  branch: json['branch'] as String?,
  chequeDate: json['chequeDate'] as String?,
  chequeNumber: json['chequeNumber'] as String?,
  claimId: json['claimId'] as String?,
  claimNumber: json['claimNumber'] as String?,
  clearances: (json['clearances'] as List<dynamic>?)
      ?.map((e) => ClearanceView.fromJson(e as Map<String, dynamic>))
      .toList(),
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  customer: json['customer'] == null
      ? null
      : ChequeReceiptCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  id: json['id'] as String?,
  note: json['note'] as String?,
  number: json['number'] as String?,
  paymentId: json['paymentId'] as String?,
  postDated: json['postDated'] as bool?,
  presentation: (json['presentation'] as num?)?.toInt(),
  receivedByMembershipId: json['receivedByMembershipId'] as String?,
  receivedOn: json['receivedOn'] as String?,
  returns: (json['returns'] as List<dynamic>?)
      ?.map((e) => ChequeReturnView.fromJson(e as Map<String, dynamic>))
      .toList(),
  stale: json['stale'] as bool?,
  status: json['status'] == null ? null : ChequeReceiptViewStatus.fromJson(json['status'] as String),
  unappliedAmount: (json['unappliedAmount'] as num?)?.toInt(),
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$ChequeReceiptViewToJson(_ChequeReceiptView instance) => <String, dynamic>{
  'allocatedAmount': instance.allocatedAmount,
  'amount': instance.amount,
  'bankName': instance.bankName,
  'branch': instance.branch,
  'chequeDate': instance.chequeDate,
  'chequeNumber': instance.chequeNumber,
  'claimId': instance.claimId,
  'claimNumber': instance.claimNumber,
  'clearances': instance.clearances,
  'createdAt': instance.createdAt?.toIso8601String(),
  'customer': instance.customer,
  'id': instance.id,
  'note': instance.note,
  'number': instance.number,
  'paymentId': instance.paymentId,
  'postDated': instance.postDated,
  'presentation': instance.presentation,
  'receivedByMembershipId': instance.receivedByMembershipId,
  'receivedOn': instance.receivedOn,
  'returns': instance.returns,
  'stale': instance.stale,
  'status': instance.status,
  'unappliedAmount': instance.unappliedAmount,
  'version': instance.version,
};
