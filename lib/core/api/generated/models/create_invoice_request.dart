// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'invoice_charge_request.dart';
import 'issue_line_request.dart';

part 'create_invoice_request.freezed.dart';
part 'create_invoice_request.g.dart';

/// An invoice entered by hand; its number is assigned (<code>AN2612-00001</code>).
@Freezed()
abstract class CreateInvoiceRequest with _$CreateInvoiceRequest {
  const factory CreateInvoiceRequest({
    required String customerId,
    List<InvoiceChargeRequest>? charges,
    String? dueDate,
    String? invoiceDate,
    List<IssueLineRequest>? lines,
    String? note,
  }) = _CreateInvoiceRequest;

  factory CreateInvoiceRequest.fromJson(Map<String, Object?> json) => _$CreateInvoiceRequestFromJson(json);
}
