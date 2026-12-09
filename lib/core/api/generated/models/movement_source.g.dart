// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movement_source.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MovementSource _$MovementSourceFromJson(Map<String, dynamic> json) =>
    _MovementSource(
      id: json['id'] as String?,
      line: (json['line'] as num?)?.toInt(),
      type: json['type'] as String?,
    );

Map<String, dynamic> _$MovementSourceToJson(_MovementSource instance) =>
    <String, dynamic>{
      'id': instance.id,
      'line': instance.line,
      'type': instance.type,
    };
