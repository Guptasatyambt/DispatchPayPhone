// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'unmatched_payment_row.freezed.dart';
part 'unmatched_payment_row.g.dart';

@Freezed()
abstract class UnmatchedPaymentRow with _$UnmatchedPaymentRow {
  const factory UnmatchedPaymentRow({
    int? amount,
    String? customerId,
    String? customerName,
    String? id,
    String? kind,
    String? number,
    String? receivedOn,
    int? unappliedAmount,
  }) = _UnmatchedPaymentRow;

  factory UnmatchedPaymentRow.fromJson(Map<String, Object?> json) => _$UnmatchedPaymentRowFromJson(json);
}
