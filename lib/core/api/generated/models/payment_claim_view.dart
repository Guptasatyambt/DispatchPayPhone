// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'claim_invoice_view.dart';
import 'payment_claim_customer_view.dart';
import 'payment_claim_view_method.dart';
import 'payment_claim_view_status.dart';
import 'proof_view.dart';

part 'payment_claim_view.freezed.dart';
part 'payment_claim_view.g.dart';

/// A claim; <code>amount</code> in paise. It never counts toward what the customer owes.
@Freezed()
abstract class PaymentClaimView with _$PaymentClaimView {
  const factory PaymentClaimView({
    int? amount,
    DateTime? createdAt,
    PaymentClaimCustomerView? customer,
    String? id,
    List<ClaimInvoiceView>? invoices,
    PaymentClaimViewMethod? method,
    String? note,
    String? number,
    String? paidOn,

    /// its proof files, oldest first; expired uploads left out
    List<ProofView>? proofs,
    String? reference,
    PaymentClaimViewStatus? status,
    String? submittedByMembershipId,
    int? version,
    String? withdrawalNote,
    DateTime? withdrawnAt,
    String? withdrawnByMembershipId,
  }) = _PaymentClaimView;

  factory PaymentClaimView.fromJson(Map<String, Object?> json) => _$PaymentClaimViewFromJson(json);
}
