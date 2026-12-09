// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'godown_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GodownView _$GodownViewFromJson(Map<String, dynamic> json) => _GodownView(
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  id: json['id'] as String?,
  name: json['name'] as String?,
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  version: (json['version'] as num?)?.toInt(),
);

Map<String, dynamic> _$GodownViewToJson(_GodownView instance) =>
    <String, dynamic>{
      'createdAt': instance.createdAt?.toIso8601String(),
      'id': instance.id,
      'name': instance.name,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'version': instance.version,
    };
