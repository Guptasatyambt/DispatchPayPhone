// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'problem.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Problem _$ProblemFromJson(Map<String, dynamic> json) => _Problem(
  code: json['code'] as String?,
  correlationId: json['correlationId'] as String?,
  detail: json['detail'] as String?,
  errors: (json['errors'] as List<dynamic>?)?.map((e) => Errors.fromJson(e as Map<String, dynamic>)).toList(),
  instance: json['instance'] as String?,
  latestBuild: (json['latestBuild'] as num?)?.toInt(),
  minSupportedBuild: (json['minSupportedBuild'] as num?)?.toInt(),
  status: (json['status'] as num?)?.toInt(),
  storeUrl: json['storeUrl'] as String?,
  timestamp: json['timestamp'] == null ? null : DateTime.parse(json['timestamp'] as String),
  title: json['title'] as String?,
  type: json['type'] as String?,
);

Map<String, dynamic> _$ProblemToJson(_Problem instance) => <String, dynamic>{
  'code': instance.code,
  'correlationId': instance.correlationId,
  'detail': instance.detail,
  'errors': instance.errors,
  'instance': instance.instance,
  'latestBuild': instance.latestBuild,
  'minSupportedBuild': instance.minSupportedBuild,
  'status': instance.status,
  'storeUrl': instance.storeUrl,
  'timestamp': instance.timestamp?.toIso8601String(),
  'title': instance.title,
  'type': instance.type,
};
