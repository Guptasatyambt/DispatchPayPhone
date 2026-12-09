// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'statement_entry.freezed.dart';
part 'statement_entry.g.dart';

@Freezed()
abstract class StatementEntry with _$StatementEntry {
  const factory StatementEntry({
    /// owed after this entry
    int? balance,
    int? credit,
    String? date,
    int? debit,
    String? id,
    String? number,

    /// <code>OPENING_BALANCE</code>, <code>INVOICE</code>, <code>CREDIT_NOTE</code> or.
    ///                 <code>ADJUSTMENT_&lt;type&gt;</code> (for example <code>ADJUSTMENT_TDS</code>).
    String? type,
  }) = _StatementEntry;
  
  factory StatementEntry.fromJson(Map<String, Object?> json) => _$StatementEntryFromJson(json);
}
