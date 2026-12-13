// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'cheque_receipt_request.freezed.dart';
part 'cheque_receipt_request.g.dart';

@Freezed()
abstract class ChequeReceiptRequest with _$ChequeReceiptRequest {
  const factory ChequeReceiptRequest({
    int? amount,
    String? bankName,
    String? branch,

    /// the date on the cheque, like 2026-12-01; may be in the future (post-dated)
    String? chequeDate,

    /// the 6 digits printed on the cheque
    String? chequeNumber,

    /// a submitted CHEQUE claim of the customer this answers
    String? claimId,
    String? customerId,
    String? note,

    /// the date received; today when omitted
    String? receivedOn,
  }) = _ChequeReceiptRequest;

  factory ChequeReceiptRequest.fromJson(Map<String, Object?> json) => _$ChequeReceiptRequestFromJson(json);
}
