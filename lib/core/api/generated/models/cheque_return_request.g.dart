// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cheque_return_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChequeReturnRequest _$ChequeReturnRequestFromJson(Map<String, dynamic> json) =>
    _ChequeReturnRequest(reason: json['reason'] as String?, returnedOn: json['returnedOn'] as String?);

Map<String, dynamic> _$ChequeReturnRequestToJson(_ChequeReturnRequest instance) => <String, dynamic>{
  'reason': instance.reason,
  'returnedOn': instance.returnedOn,
};
