// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'import_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ImportView _$ImportViewFromJson(Map<String, dynamic> json) => _ImportView(
  columns: (json['columns'] as List<dynamic>?)
      ?.map((e) => e as String)
      .toList(),
  commitAvailable: json['commitAvailable'] as bool?,
  committedAt: json['committedAt'] == null
      ? null
      : DateTime.parse(json['committedAt'] as String),
  committedByMembershipId: json['committedByMembershipId'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  createdByMembershipId: json['createdByMembershipId'] as String?,
  errorRows: (json['errorRows'] as num?)?.toInt(),
  failure: json['failure'] == null
      ? null
      : Failure.fromJson(json['failure'] as Map<String, dynamic>),
  fileName: json['fileName'] as String?,
  id: json['id'] as String?,
  rows: json['rows'] == null
      ? null
      : PageResponseRowView.fromJson(json['rows'] as Map<String, dynamic>),
  sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
  status: json['status'] == null
      ? null
      : ImportViewStatus.fromJson(json['status'] as String),
  totalRows: (json['totalRows'] as num?)?.toInt(),
  type: json['type'] == null
      ? null
      : ImportViewType.fromJson(json['type'] as String),
  updatedAt: json['updatedAt'] == null
      ? null
      : DateTime.parse(json['updatedAt'] as String),
  validatedAt: json['validatedAt'] == null
      ? null
      : DateTime.parse(json['validatedAt'] as String),
  validatedByMembershipId: json['validatedByMembershipId'] as String?,
);

Map<String, dynamic> _$ImportViewToJson(_ImportView instance) =>
    <String, dynamic>{
      'columns': instance.columns,
      'commitAvailable': instance.commitAvailable,
      'committedAt': instance.committedAt?.toIso8601String(),
      'committedByMembershipId': instance.committedByMembershipId,
      'createdAt': instance.createdAt?.toIso8601String(),
      'createdByMembershipId': instance.createdByMembershipId,
      'errorRows': instance.errorRows,
      'failure': instance.failure,
      'fileName': instance.fileName,
      'id': instance.id,
      'rows': instance.rows,
      'sizeBytes': instance.sizeBytes,
      'status': instance.status,
      'totalRows': instance.totalRows,
      'type': instance.type,
      'updatedAt': instance.updatedAt?.toIso8601String(),
      'validatedAt': instance.validatedAt?.toIso8601String(),
      'validatedByMembershipId': instance.validatedByMembershipId,
    };
