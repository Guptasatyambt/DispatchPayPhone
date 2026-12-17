// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'export_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ExportView _$ExportViewFromJson(Map<String, dynamic> json) => _ExportView(
  asOf: json['asOf'] as String?,
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  downloadUrl: json['downloadUrl'] as String?,
  downloadUrlExpiresAt: json['downloadUrlExpiresAt'] == null
      ? null
      : DateTime.parse(json['downloadUrlExpiresAt'] as String),
  errorCode: json['errorCode'] as String?,
  errorMessage: json['errorMessage'] as String?,
  expiresAt: json['expiresAt'] == null ? null : DateTime.parse(json['expiresAt'] as String),
  fileName: json['fileName'] as String?,
  finishedAt: json['finishedAt'] == null ? null : DateTime.parse(json['finishedAt'] as String),
  id: json['id'] as String?,
  report: json['report'] == null ? null : ExportViewReport.fromJson(json['report'] as String),
  requestedByMembershipId: json['requestedByMembershipId'] as String?,
  rowCount: (json['rowCount'] as num?)?.toInt(),
  status: json['status'] == null ? null : ExportViewStatus.fromJson(json['status'] as String),
);

Map<String, dynamic> _$ExportViewToJson(_ExportView instance) => <String, dynamic>{
  'asOf': instance.asOf,
  'createdAt': instance.createdAt?.toIso8601String(),
  'downloadUrl': instance.downloadUrl,
  'downloadUrlExpiresAt': instance.downloadUrlExpiresAt?.toIso8601String(),
  'errorCode': instance.errorCode,
  'errorMessage': instance.errorMessage,
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'fileName': instance.fileName,
  'finishedAt': instance.finishedAt?.toIso8601String(),
  'id': instance.id,
  'report': instance.report,
  'requestedByMembershipId': instance.requestedByMembershipId,
  'rowCount': instance.rowCount,
  'status': instance.status,
};
