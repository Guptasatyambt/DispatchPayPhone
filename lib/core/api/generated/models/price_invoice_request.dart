// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'invoice_charge_request.dart';
import 'invoice_line_price_request.dart';

part 'price_invoice_request.freezed.dart';
part 'price_invoice_request.g.dart';

/// Omitted fields are unchanged; <code>charges</code> replace all when given.
@Freezed()
abstract class PriceInvoiceRequest with _$PriceInvoiceRequest {
  const factory PriceInvoiceRequest({
    required int version,
    List<InvoiceChargeRequest>? charges,
    String? dueDate,
    List<InvoiceLinePriceRequest>? lines,
    String? note,
  }) = _PriceInvoiceRequest;

  factory PriceInvoiceRequest.fromJson(Map<String, Object?> json) => _$PriceInvoiceRequestFromJson(json);
}
