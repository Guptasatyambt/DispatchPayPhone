// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'invoice_charge_request.dart';

part 'invoice_request.freezed.dart';
part 'invoice_request.g.dart';

/// An external invoice: <code>total = goodsAmount - discountAmount + Σ charges</code>.
@Freezed()
abstract class InvoiceRequest with _$InvoiceRequest {
  const factory InvoiceRequest({
    List<InvoiceChargeRequest>? charges,
    int? discountAmount,
    String? dueDate,
    int? goodsAmount,
    String? invoiceDate,
    String? note,
    String? number,
  }) = _InvoiceRequest;
  
  factory InvoiceRequest.fromJson(Map<String, Object?> json) => _$InvoiceRequestFromJson(json);
}
