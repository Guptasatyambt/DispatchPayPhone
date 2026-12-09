// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_import_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateImportRequest _$CreateImportRequestFromJson(Map<String, dynamic> json) =>
    _CreateImportRequest(
      fileName: json['fileName'] as String,
      sizeBytes: (json['sizeBytes'] as num).toInt(),
      type: json['type'] as String,
    );

Map<String, dynamic> _$CreateImportRequestToJson(
  _CreateImportRequest instance,
) => <String, dynamic>{
  'fileName': instance.fileName,
  'sizeBytes': instance.sizeBytes,
  'type': instance.type,
};
