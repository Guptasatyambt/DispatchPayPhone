// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'rejection_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RejectionView _$RejectionViewFromJson(Map<String, dynamic> json) => _RejectionView(
  decidedAt: json['decidedAt'] == null ? null : DateTime.parse(json['decidedAt'] as String),
  decidedByMembershipId: json['decidedByMembershipId'] as String?,
  decisionId: json['decisionId'] as String?,
  reason: json['reason'] as String?,
);

Map<String, dynamic> _$RejectionViewToJson(_RejectionView instance) => <String, dynamic>{
  'decidedAt': instance.decidedAt?.toIso8601String(),
  'decidedByMembershipId': instance.decidedByMembershipId,
  'decisionId': instance.decisionId,
  'reason': instance.reason,
};
