// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'decision_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DecisionView _$DecisionViewFromJson(Map<String, dynamic> json) => _DecisionView(
  allocation: json['allocation'] == null
      ? null
      : AllocationDetailView.fromJson(json['allocation'] as Map<String, dynamic>),
  amount: (json['amount'] as num?)?.toInt(),
  decidedAt: json['decidedAt'] == null ? null : DateTime.parse(json['decidedAt'] as String),
  decidedByMembershipId: json['decidedByMembershipId'] as String?,
  decision: json['decision'] == null ? null : DecisionViewDecision.fromJson(json['decision'] as String),
  id: json['id'] as String?,
  invoiceId: json['invoiceId'] as String?,
  invoiceNumber: json['invoiceNumber'] as String?,
  paymentId: json['paymentId'] as String?,
  reason: json['reason'] as String?,
  recordId: json['recordId'] as String?,
  rules: (json['rules'] as List<dynamic>?)?.map((e) => e as String).toList(),
  rulesVersion: json['rulesVersion'] as String?,
  strength: json['strength'] == null ? null : DecisionViewStrength.fromJson(json['strength'] as String),
);

Map<String, dynamic> _$DecisionViewToJson(_DecisionView instance) => <String, dynamic>{
  'allocation': instance.allocation,
  'amount': instance.amount,
  'decidedAt': instance.decidedAt?.toIso8601String(),
  'decidedByMembershipId': instance.decidedByMembershipId,
  'decision': instance.decision,
  'id': instance.id,
  'invoiceId': instance.invoiceId,
  'invoiceNumber': instance.invoiceNumber,
  'paymentId': instance.paymentId,
  'reason': instance.reason,
  'recordId': instance.recordId,
  'rules': instance.rules,
  'rulesVersion': instance.rulesVersion,
  'strength': instance.strength,
};
