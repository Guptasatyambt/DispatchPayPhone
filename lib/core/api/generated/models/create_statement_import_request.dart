// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_statement_import_request.freezed.dart';
part 'create_statement_import_request.g.dart';

@Freezed()
abstract class CreateStatementImportRequest with _$CreateStatementImportRequest {
  const factory CreateStatementImportRequest({
    required String bankAccountId,
    required String fileName,

    /// exact size of the file that will be uploaded
    required int sizeBytes,
  }) = _CreateStatementImportRequest;

  factory CreateStatementImportRequest.fromJson(Map<String, Object?> json) =>
      _$CreateStatementImportRequestFromJson(json);
}
