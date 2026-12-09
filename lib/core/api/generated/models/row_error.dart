// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'row_error.freezed.dart';
part 'row_error.g.dart';

/// Why one cell (or the whole row, when <code>column</code> is <code>null</code>) cannot be imported. Codes are.
///  stable; clients branch on them, never on the message.
@Freezed()
abstract class RowError with _$RowError {
  const factory RowError({
    String? code,
    String? column,
    String? message,
  }) = _RowError;
  
  factory RowError.fromJson(Map<String, Object?> json) => _$RowErrorFromJson(json);
}
