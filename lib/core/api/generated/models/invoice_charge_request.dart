// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_charge_request.freezed.dart';
part 'invoice_charge_request.g.dart';

@Freezed()
abstract class InvoiceChargeRequest with _$InvoiceChargeRequest {
  const factory InvoiceChargeRequest({
    int? amount,
    String? label,

    /// <code>TAX</code> or <code>OTHER</code>; a tax charge without a label is labelled "Tax"
    String? type,
  }) = _InvoiceChargeRequest;
  
  factory InvoiceChargeRequest.fromJson(Map<String, Object?> json) => _$InvoiceChargeRequestFromJson(json);
}
