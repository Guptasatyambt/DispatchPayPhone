// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_statement_import_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateStatementImportRequest _$CreateStatementImportRequestFromJson(Map<String, dynamic> json) =>
    _CreateStatementImportRequest(
      bankAccountId: json['bankAccountId'] as String,
      fileName: json['fileName'] as String,
      sizeBytes: (json['sizeBytes'] as num).toInt(),
    );

Map<String, dynamic> _$CreateStatementImportRequestToJson(_CreateStatementImportRequest instance) => <String, dynamic>{
  'bankAccountId': instance.bankAccountId,
  'fileName': instance.fileName,
  'sizeBytes': instance.sizeBytes,
};
