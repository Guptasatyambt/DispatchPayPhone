// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'unmatched_claim_row.freezed.dart';
part 'unmatched_claim_row.g.dart';

@Freezed()
abstract class UnmatchedClaimRow with _$UnmatchedClaimRow {
  const factory UnmatchedClaimRow({
    int? amount,
    String? customerId,
    String? customerName,
    String? id,
    String? method,
    String? number,
    String? paidOn,
    String? reference,
  }) = _UnmatchedClaimRow;

  factory UnmatchedClaimRow.fromJson(Map<String, Object?> json) => _$UnmatchedClaimRowFromJson(json);
}
