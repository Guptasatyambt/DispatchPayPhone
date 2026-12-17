// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sync_commands_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SyncCommandsRequest _$SyncCommandsRequestFromJson(Map<String, dynamic> json) => _SyncCommandsRequest(
  commands: (json['commands'] as List<dynamic>).map((e) => SyncCommand.fromJson(e as Map<String, dynamic>)).toList(),
);

Map<String, dynamic> _$SyncCommandsRequestToJson(_SyncCommandsRequest instance) => <String, dynamic>{
  'commands': instance.commands,
};
