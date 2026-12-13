// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocation_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllocationRequest _$AllocationRequestFromJson(Map<String, dynamic> json) =>
    _AllocationRequest(amount: (json['amount'] as num?)?.toInt(), invoiceId: json['invoiceId'] as String?);

Map<String, dynamic> _$AllocationRequestToJson(_AllocationRequest instance) => <String, dynamic>{
  'amount': instance.amount,
  'invoiceId': instance.invoiceId,
};
