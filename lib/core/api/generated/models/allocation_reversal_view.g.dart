// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'allocation_reversal_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AllocationReversalView _$AllocationReversalViewFromJson(Map<String, dynamic> json) => _AllocationReversalView(
  reason: json['reason'] as String?,
  reversedAt: json['reversedAt'] == null ? null : DateTime.parse(json['reversedAt'] as String),
  reversedByMembershipId: json['reversedByMembershipId'] as String?,
  reversedOn: json['reversedOn'] as String?,
);

Map<String, dynamic> _$AllocationReversalViewToJson(_AllocationReversalView instance) => <String, dynamic>{
  'reason': instance.reason,
  'reversedAt': instance.reversedAt?.toIso8601String(),
  'reversedByMembershipId': instance.reversedByMembershipId,
  'reversedOn': instance.reversedOn,
};
