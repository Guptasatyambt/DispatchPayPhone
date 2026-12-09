// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'error_report.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ErrorReport _$ErrorReportFromJson(Map<String, dynamic> json) => _ErrorReport(
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  fileName: json['fileName'] as String?,
  url: json['url'] as String?,
);

Map<String, dynamic> _$ErrorReportToJson(_ErrorReport instance) =>
    <String, dynamic>{
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'fileName': instance.fileName,
      'url': instance.url,
    };
