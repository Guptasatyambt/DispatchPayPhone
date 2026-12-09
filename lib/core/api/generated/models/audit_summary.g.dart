// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuditSummary _$AuditSummaryFromJson(Map<String, dynamic> json) =>
    _AuditSummary(
      action: json['action'] as String?,
      actorMembershipId: json['actorMembershipId'] as String?,
      actorType: json['actorType'] as String?,
      occurredAt: json['occurredAt'] == null
          ? null
          : DateTime.parse(json['occurredAt'] as String),
    );

Map<String, dynamic> _$AuditSummaryToJson(_AuditSummary instance) =>
    <String, dynamic>{
      'action': instance.action,
      'actorMembershipId': instance.actorMembershipId,
      'actorType': instance.actorType,
      'occurredAt': instance.occurredAt?.toIso8601String(),
    };
