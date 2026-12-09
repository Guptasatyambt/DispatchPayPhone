// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'reversal_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ReversalView _$ReversalViewFromJson(Map<String, dynamic> json) =>
    _ReversalView(
      id: json['id'] as String?,
      lines: (json['lines'] as List<dynamic>?)
          ?.map((e) => ReversalLineView.fromJson(e as Map<String, dynamic>))
          .toList(),
      note: json['note'] as String?,
      reason: json['reason'] == null
          ? null
          : ReversalViewReason.fromJson(json['reason'] as String),
      reversedAt: json['reversedAt'] == null
          ? null
          : DateTime.parse(json['reversedAt'] as String),
      reversedByMembershipId: json['reversedByMembershipId'] as String?,
    );

Map<String, dynamic> _$ReversalViewToJson(_ReversalView instance) =>
    <String, dynamic>{
      'id': instance.id,
      'lines': instance.lines,
      'note': instance.note,
      'reason': instance.reason,
      'reversedAt': instance.reversedAt?.toIso8601String(),
      'reversedByMembershipId': instance.reversedByMembershipId,
    };
