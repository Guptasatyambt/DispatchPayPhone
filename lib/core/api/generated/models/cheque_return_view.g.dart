// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cheque_return_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChequeReturnView _$ChequeReturnViewFromJson(Map<String, dynamic> json) => _ChequeReturnView(
  paymentId: json['paymentId'] as String?,
  presentation: (json['presentation'] as num?)?.toInt(),
  reason: json['reason'] as String?,
  returnedAt: json['returnedAt'] == null ? null : DateTime.parse(json['returnedAt'] as String),
  returnedByMembershipId: json['returnedByMembershipId'] as String?,
  returnedOn: json['returnedOn'] as String?,
);

Map<String, dynamic> _$ChequeReturnViewToJson(_ChequeReturnView instance) => <String, dynamic>{
  'paymentId': instance.paymentId,
  'presentation': instance.presentation,
  'reason': instance.reason,
  'returnedAt': instance.returnedAt?.toIso8601String(),
  'returnedByMembershipId': instance.returnedByMembershipId,
  'returnedOn': instance.returnedOn,
};
