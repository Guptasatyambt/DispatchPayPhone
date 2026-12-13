// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'cheque_receipt_customer_view.dart';
import 'cheque_receipt_view_status.dart';
import 'cheque_return_view.dart';
import 'clearance_view.dart';

part 'cheque_receipt_view.freezed.dart';
part 'cheque_receipt_view.g.dart';

/// A cheque; amounts in paise. Only a <code>CLEARED</code> cheque counts:.
///  <code>unappliedAmount = amount - allocatedAmount</code> then, otherwise both are 0.
@Freezed()
abstract class ChequeReceiptView with _$ChequeReceiptView {
  const factory ChequeReceiptView({
    int? allocatedAmount,
    int? amount,
    String? bankName,
    String? branch,
    String? chequeDate,
    String? chequeNumber,
    String? claimId,
    String? claimNumber,
    List<ClearanceView>? clearances,
    DateTime? createdAt,
    ChequeReceiptCustomerView? customer,
    String? id,
    String? note,
    String? number,

    /// the payment of the current clearance while <code>CLEARED</code>
    String? paymentId,
    bool? postDated,

    /// 1, plus one per re-presentation
    int? presentation,
    String? receivedByMembershipId,
    String? receivedOn,
    List<ChequeReturnView>? returns,

    /// pending more than {@value org.myorg.dispatchpay.payment.ChequeReceiptService.ChequeReceiptView#VALIDITY_MONTHS} months after its cheque date.
    ///                      (a warning; it can still be cleared).
    bool? stale,
    ChequeReceiptViewStatus? status,
    int? unappliedAmount,
    int? version,
  }) = _ChequeReceiptView;

  factory ChequeReceiptView.fromJson(Map<String, Object?> json) => _$ChequeReceiptViewFromJson(json);
}
