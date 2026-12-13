// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'claim_invoice_view.freezed.dart';
part 'claim_invoice_view.g.dart';

@Freezed()
abstract class ClaimInvoiceView with _$ClaimInvoiceView {
  const factory ClaimInvoiceView({
    /// <code>null</code> when the payer did not say
    int? amount,
    String? invoiceId,
    String? invoiceNumber,
  }) = _ClaimInvoiceView;

  factory ClaimInvoiceView.fromJson(Map<String, Object?> json) => _$ClaimInvoiceViewFromJson(json);
}
