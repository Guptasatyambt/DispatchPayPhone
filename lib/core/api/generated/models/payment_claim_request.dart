// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'claimed_invoice_request.dart';

part 'payment_claim_request.freezed.dart';
part 'payment_claim_request.g.dart';

@Freezed()
abstract class PaymentClaimRequest with _$PaymentClaimRequest {
  const factory PaymentClaimRequest({
    int? amount,
    String? customerId,

    /// invoices of the customer this is meant to pay, as matching hints
    List<ClaimedInvoiceRequest>? invoices,

    /// one of {@link PaymentMethod PaymentMethod}
    String? method,
    String? note,

    /// the date paid, like 2026-12-01; today when omitted
    String? paidOn,

    /// UTR, transaction id or cheque number; required for UPI, BANK_TRANSFER, CHEQUE
    String? reference,
  }) = _PaymentClaimRequest;

  factory PaymentClaimRequest.fromJson(Map<String, Object?> json) => _$PaymentClaimRequestFromJson(json);
}
