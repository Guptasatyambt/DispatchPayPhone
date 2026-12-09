// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'created_import.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreatedImport _$CreatedImportFromJson(Map<String, dynamic> json) =>
    _CreatedImport(
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      fileName: json['fileName'] as String?,
      id: json['id'] as String?,
      sizeBytes: (json['sizeBytes'] as num?)?.toInt(),
      status: json['status'] == null
          ? null
          : CreatedImportStatus.fromJson(json['status'] as String),
      type: json['type'] == null
          ? null
          : CreatedImportType.fromJson(json['type'] as String),
      upload: json['upload'] == null
          ? null
          : Upload.fromJson(json['upload'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$CreatedImportToJson(_CreatedImport instance) =>
    <String, dynamic>{
      'createdAt': instance.createdAt?.toIso8601String(),
      'fileName': instance.fileName,
      'id': instance.id,
      'sizeBytes': instance.sizeBytes,
      'status': instance.status,
      'type': instance.type,
      'upload': instance.upload,
    };
