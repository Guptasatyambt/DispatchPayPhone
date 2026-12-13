// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_feed_customer_view.dart';
import 'payment_item_view_allocation_status.dart';
import 'payment_item_view_capture_status.dart';
import 'payment_item_view_evidence_status.dart';
import 'payment_item_view_settlement_status.dart';
import 'payment_item_view_source.dart';

part 'payment_item_view.freezed.dart';
part 'payment_item_view.g.dart';

/// One money record; amounts in paise. <code>unappliedAmount = amount - allocatedAmount</code> while.
///  settled (0 otherwise, and for a linked credit, whose money is its cheque's).
@Freezed()
abstract class PaymentItemView with _$PaymentItemView {
  const factory PaymentItemView({
    bool? allocatable,
    int? allocatedAmount,
    PaymentItemViewAllocationStatus? allocationStatus,
    int? amount,
    PaymentItemViewCaptureStatus? captureStatus,
    String? claimId,
    String? claimNumber,

    /// a cheque's linked bank credit, or a linked credit's cheque: the same money
    String? counterpartId,
    DateTime? createdAt,
    PaymentFeedCustomerView? customer,

    /// the date received (cash, cheque) or credited (bank credit) (calendar date, yyyy-MM-dd)
    String? date,
    PaymentItemViewEvidenceStatus? evidenceStatus,
    String? id,
    String? number,

    /// the payment it currently settles
    String? paymentId,
    String? recordedByMembershipId,

    /// the cheque number or the bank's reference
    String? reference,
    PaymentItemViewSettlementStatus? settlementStatus,
    PaymentItemViewSource? source,

    /// the record's own status (for example a cheque's <code>PENDING</code>)
    String? status,
    int? unappliedAmount,
  }) = _PaymentItemView;

  factory PaymentItemView.fromJson(Map<String, Object?> json) => _$PaymentItemViewFromJson(json);
}
