// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_customer_view.dart';
import 'customer_advance_view_kind.dart';
import 'customer_advance_view_type.dart';

part 'customer_advance_view.freezed.dart';
part 'customer_advance_view.g.dart';

/// Value of a customer not yet applied to invoices: a settled payment or an approved credit note on.
///  account. Amounts in paise; <code>amount = allocatedAmount + unappliedAmount</code>.
@Freezed()
abstract class CustomerAdvanceView with _$CustomerAdvanceView {
  const factory CustomerAdvanceView({
    int? allocatedAmount,
    int? amount,
    DateTime? createdAt,
    AllocationCustomerView? customer,
    String? date,

    /// the money record (<code>/v1/payments/{id</code>}) or the credit note; the id to allocate.
    ///                   with <code>POST /v1/customer-advances/{id</code>/allocations}.
    String? id,

    /// the payment's kind; <code>null</code> for a credit note
    CustomerAdvanceViewKind? kind,
    String? number,

    /// the payment; <code>null</code> for a credit note
    String? paymentId,
    CustomerAdvanceViewType? type,
    int? unappliedAmount,
  }) = _CustomerAdvanceView;

  factory CustomerAdvanceView.fromJson(Map<String, Object?> json) => _$CustomerAdvanceViewFromJson(json);
}
