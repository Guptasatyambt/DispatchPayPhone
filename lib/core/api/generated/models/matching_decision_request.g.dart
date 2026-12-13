// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'matching_decision_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MatchingDecisionRequest _$MatchingDecisionRequestFromJson(Map<String, dynamic> json) => _MatchingDecisionRequest(
  allocatedOn: json['allocatedOn'] as String?,
  amount: (json['amount'] as num?)?.toInt(),
  decision: json['decision'] as String?,
  invoiceId: json['invoiceId'] as String?,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$MatchingDecisionRequestToJson(_MatchingDecisionRequest instance) => <String, dynamic>{
  'allocatedOn': instance.allocatedOn,
  'amount': instance.amount,
  'decision': instance.decision,
  'invoiceId': instance.invoiceId,
  'reason': instance.reason,
};
