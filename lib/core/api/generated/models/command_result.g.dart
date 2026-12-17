// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'command_result.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CommandResult _$CommandResultFromJson(Map<String, dynamic> json) => _CommandResult(
  clientCommandId: json['clientCommandId'] as String?,
  error: json['error'] == null ? null : CommandError.fromJson(json['error'] as Map<String, dynamic>),
  replayed: json['replayed'] as bool?,
  resourceId: json['resourceId'] as String?,
  resourceType: json['resourceType'] as String?,
  result: json['result'],
  status: json['status'] == null ? null : CommandResultStatus.fromJson(json['status'] as String),
  type: json['type'] as String?,
);

Map<String, dynamic> _$CommandResultToJson(_CommandResult instance) => <String, dynamic>{
  'clientCommandId': instance.clientCommandId,
  'error': instance.error,
  'replayed': instance.replayed,
  'resourceId': instance.resourceId,
  'resourceType': instance.resourceType,
  'result': instance.result,
  'status': instance.status,
  'type': instance.type,
};
