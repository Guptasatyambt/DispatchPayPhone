// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_request.dart';

part 'cash_receipt_request.freezed.dart';
part 'cash_receipt_request.g.dart';

@Freezed()
abstract class CashReceiptRequest with _$CashReceiptRequest {
  const factory CashReceiptRequest({
    /// parts of the receipt applied to the customer's open invoices; needs.
    ///                     <code>ALLOCATION_MANAGE</code>.
    List<AllocationRequest>? allocations,
    int? amount,

    /// a submitted CASH claim of the customer this answers
    String? claimId,
    String? customerId,
    String? note,

    /// the date received, like 2026-12-01; today when omitted
    String? receivedOn,
  }) = _CashReceiptRequest;

  factory CashReceiptRequest.fromJson(Map<String, Object?> json) => _$CashReceiptRequestFromJson(json);
}
