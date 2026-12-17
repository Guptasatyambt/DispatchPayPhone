// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'unmatched_bank_credit_row.freezed.dart';
part 'unmatched_bank_credit_row.g.dart';

@Freezed()
abstract class UnmatchedBankCreditRow with _$UnmatchedBankCreditRow {
  const factory UnmatchedBankCreditRow({
    int? amount,
    String? id,
    String? number,
    String? reference,
    String? status,
    String? txnDate,
  }) = _UnmatchedBankCreditRow;

  factory UnmatchedBankCreditRow.fromJson(Map<String, Object?> json) => _$UnmatchedBankCreditRowFromJson(json);
}
