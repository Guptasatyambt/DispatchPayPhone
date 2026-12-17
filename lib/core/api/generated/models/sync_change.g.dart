// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_change.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncChange _$SyncChangeFromJson(Map<String, dynamic> json) => _SyncChange(
  data: json['data'],
  id: json['id'] as String?,
  op: json['op'] == null ? null : SyncChangeOp.fromJson(json['op'] as String),
  type: json['type'] == null ? null : SyncChangeType.fromJson(json['type'] as String),
);

Map<String, dynamic> _$SyncChangeToJson(_SyncChange instance) => <String, dynamic>{
  'data': instance.data,
  'id': instance.id,
  'op': instance.op,
  'type': instance.type,
};
