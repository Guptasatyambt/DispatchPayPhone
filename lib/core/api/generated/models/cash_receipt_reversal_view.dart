// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'cash_receipt_reversal_view.freezed.dart';
part 'cash_receipt_reversal_view.g.dart';

@Freezed()
abstract class CashReceiptReversalView with _$CashReceiptReversalView {
  const factory CashReceiptReversalView({
    String? reason,
    DateTime? reversedAt,
    String? reversedByMembershipId,
    String? reversedOn,
  }) = _CashReceiptReversalView;

  factory CashReceiptReversalView.fromJson(Map<String, Object?> json) => _$CashReceiptReversalViewFromJson(json);
}
