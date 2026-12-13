// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'import_result.dart';
import 'import_view.dart';

part 'statement_import_view.freezed.dart';
part 'statement_import_view.g.dart';

/// A statement import and, once committed, how its lines landed: <code>skippedRows</code> are rows the.
///  account already had (same reference and direction), imported by an earlier statement.
@Freezed()
abstract class StatementImportView with _$StatementImportView {
  const factory StatementImportView({
    String? bankAccountId,
    ImportView? importJob,

    /// <code>null</code> until committed
    ImportResult? result,

    /// <code>null</code> until committed
    int? skippedRows,
  }) = _StatementImportView;

  factory StatementImportView.fromJson(Map<String, Object?> json) => _$StatementImportViewFromJson(json);
}
