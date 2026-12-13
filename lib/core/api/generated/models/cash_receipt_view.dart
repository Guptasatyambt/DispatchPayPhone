// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_view.dart';
import 'cash_receipt_customer_view.dart';
import 'cash_receipt_reversal_view.dart';
import 'cash_receipt_view_status.dart';

part 'cash_receipt_view.freezed.dart';
part 'cash_receipt_view.g.dart';

/// A cash receipt; amounts in paise. <code>unappliedAmount = amount - allocatedAmount</code> while.
///  <code>SETTLED</code>; nothing of a reversed receipt counts.
@Freezed()
abstract class CashReceiptView with _$CashReceiptView {
  const factory CashReceiptView({
    int? allocatedAmount,
    List<AllocationView>? allocations,
    int? amount,
    String? claimId,
    String? claimNumber,
    DateTime? createdAt,
    CashReceiptCustomerView? customer,
    String? id,
    String? note,
    String? number,
    String? receivedByMembershipId,
    String? receivedOn,

    /// <code>null</code> unless reversed
    CashReceiptReversalView? reversal,
    CashReceiptViewStatus? status,
    int? unappliedAmount,
    int? version,
  }) = _CashReceiptView;

  factory CashReceiptView.fromJson(Map<String, Object?> json) => _$CashReceiptViewFromJson(json);
}
