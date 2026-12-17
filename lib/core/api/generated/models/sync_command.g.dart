// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_command.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncCommand _$SyncCommandFromJson(Map<String, dynamic> json) => _SyncCommand(
  clientCommandId: json['clientCommandId'] as String?,
  expectedVersion: (json['expectedVersion'] as num?)?.toInt(),
  occurredAt: json['occurredAt'] == null ? null : DateTime.parse(json['occurredAt'] as String),
  payload: json['payload'],
  type: json['type'] as String?,
);

Map<String, dynamic> _$SyncCommandToJson(_SyncCommand instance) => <String, dynamic>{
  'clientCommandId': instance.clientCommandId,
  'expectedVersion': instance.expectedVersion,
  'occurredAt': instance.occurredAt?.toIso8601String(),
  'payload': instance.payload,
  'type': instance.type,
};
