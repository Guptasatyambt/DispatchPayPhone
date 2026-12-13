// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'bank_credit_assign_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BankCreditAssignRequest _$BankCreditAssignRequestFromJson(Map<String, dynamic> json) => _BankCreditAssignRequest(
  allocations: (json['allocations'] as List<dynamic>?)
      ?.map((e) => AllocationRequest.fromJson(e as Map<String, dynamic>))
      .toList(),
  claimId: json['claimId'] as String?,
  customerId: json['customerId'] as String?,
);

Map<String, dynamic> _$BankCreditAssignRequestToJson(_BankCreditAssignRequest instance) => <String, dynamic>{
  'allocations': instance.allocations,
  'claimId': instance.claimId,
  'customerId': instance.customerId,
};
