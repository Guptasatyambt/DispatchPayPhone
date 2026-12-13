// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'statement_import_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_StatementImportView _$StatementImportViewFromJson(Map<String, dynamic> json) => _StatementImportView(
  bankAccountId: json['bankAccountId'] as String?,
  importJob: json['importJob'] == null ? null : ImportView.fromJson(json['importJob'] as Map<String, dynamic>),
  result: json['result'] == null ? null : ImportResult.fromJson(json['result'] as Map<String, dynamic>),
  skippedRows: (json['skippedRows'] as num?)?.toInt(),
);

Map<String, dynamic> _$StatementImportViewToJson(_StatementImportView instance) => <String, dynamic>{
  'bankAccountId': instance.bankAccountId,
  'importJob': instance.importJob,
  'result': instance.result,
  'skippedRows': instance.skippedRows,
};
