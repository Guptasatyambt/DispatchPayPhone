// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'upload.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Upload _$UploadFromJson(Map<String, dynamic> json) => _Upload(
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  headers: (json['headers'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  method: json['method'] as String?,
  url: json['url'] as String?,
);

Map<String, dynamic> _$UploadToJson(_Upload instance) => <String, dynamic>{
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'headers': instance.headers,
  'method': instance.method,
  'url': instance.url,
};
