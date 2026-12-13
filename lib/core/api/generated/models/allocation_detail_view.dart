// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_customer_view.dart';
import 'allocation_detail_view_from_type.dart';
import 'allocation_detail_view_kind.dart';
import 'allocation_detail_view_source.dart';
import 'allocation_detail_view_status.dart';
import 'allocation_reversal_view.dart';

part 'allocation_detail_view.freezed.dart';
part 'allocation_detail_view.g.dart';

/// One allocation; amount in paise.
@Freezed()
abstract class AllocationDetailView with _$AllocationDetailView {
  const factory AllocationDetailView({
    String? allocatedOn,
    int? amount,
    DateTime? createdAt,
    String? createdByMembershipId,
    AllocationCustomerView? customer,

    /// the matching decision that approved it, if any
    String? decisionId,

    /// the money record (<code>/v1/payments/{id</code>}) or the credit note applied
    String? fromId,
    AllocationDetailViewFromType? fromType,
    String? id,
    String? invoiceId,
    String? invoiceNumber,

    /// the payment's kind; <code>null</code> for a credit note
    AllocationDetailViewKind? kind,
    String? note,

    /// the payment's or credit note's number
    String? number,

    /// the payment applied; <code>null</code> for a credit note
    String? paymentId,

    /// <code>null</code> while active
    AllocationReversalView? reversal,
    AllocationDetailViewSource? source,
    AllocationDetailViewStatus? status,
  }) = _AllocationDetailView;

  factory AllocationDetailView.fromJson(Map<String, Object?> json) => _$AllocationDetailViewFromJson(json);
}
