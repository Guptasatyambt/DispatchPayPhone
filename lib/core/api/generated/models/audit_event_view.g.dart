// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'audit_event_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AuditEventView _$AuditEventViewFromJson(Map<String, dynamic> json) =>
    _AuditEventView(
      action: json['action'] as String?,
      actorMembershipId: json['actorMembershipId'] as String?,
      actorType: json['actorType'] as String?,
      approverMembershipId: json['approverMembershipId'] as String?,
      changes: (json['changes'] as Map<String, dynamic>?)?.map(
        (k, e) => MapEntry(k, AuditChange.fromJson(e as Map<String, dynamic>)),
      ),
      correlationId: json['correlationId'] as String?,
      id: json['id'] as String?,
      initiatorMembershipId: json['initiatorMembershipId'] as String?,
      occurredAt: json['occurredAt'] == null
          ? null
          : DateTime.parse(json['occurredAt'] as String),
      resourceId: json['resourceId'] as String?,
      resourceType: json['resourceType'] as String?,
      source: json['source'] as String?,
    );

Map<String, dynamic> _$AuditEventViewToJson(_AuditEventView instance) =>
    <String, dynamic>{
      'action': instance.action,
      'actorMembershipId': instance.actorMembershipId,
      'actorType': instance.actorType,
      'approverMembershipId': instance.approverMembershipId,
      'changes': instance.changes,
      'correlationId': instance.correlationId,
      'id': instance.id,
      'initiatorMembershipId': instance.initiatorMembershipId,
      'occurredAt': instance.occurredAt?.toIso8601String(),
      'resourceId': instance.resourceId,
      'resourceType': instance.resourceType,
      'source': instance.source,
    };
