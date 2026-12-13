// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'claimed_invoice_request.freezed.dart';
part 'claimed_invoice_request.g.dart';

@Freezed()
abstract class ClaimedInvoiceRequest with _$ClaimedInvoiceRequest {
  const factory ClaimedInvoiceRequest({
    /// paise of the claim meant for this invoice; omitted when not said
    int? amount,
    String? invoiceId,
  }) = _ClaimedInvoiceRequest;

  factory ClaimedInvoiceRequest.fromJson(Map<String, Object?> json) => _$ClaimedInvoiceRequestFromJson(json);
}
