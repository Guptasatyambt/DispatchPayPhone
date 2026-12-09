// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'statement_entry.dart';

part 'statement.freezed.dart';
part 'statement.g.dart';

/// Amounts in paise. <code>closingBalance = openingBalance + totalDebit - totalCredit</code>.
@Freezed()
abstract class Statement with _$Statement {
  const factory Statement({
    int? closingBalance,
    String? customerId,
    String? customerName,
    List<StatementEntry>? entries,

    /// <code>null</code>: from the first entry (calendar date, yyyy-MM-dd)
    String? from,
    int? openingBalance,
    String? to,
    int? totalCredit,
    int? totalDebit,
  }) = _Statement;
  
  factory Statement.fromJson(Map<String, Object?> json) => _$StatementFromJson(json);
}
