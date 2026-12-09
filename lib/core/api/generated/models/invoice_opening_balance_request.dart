// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'invoice_opening_balance_request.freezed.dart';
part 'invoice_opening_balance_request.g.dart';

@Freezed()
abstract class InvoiceOpeningBalanceRequest with _$InvoiceOpeningBalanceRequest {
  const factory InvoiceOpeningBalanceRequest({
    required int amount,
    required String asOfDate,
  }) = _InvoiceOpeningBalanceRequest;
  
  factory InvoiceOpeningBalanceRequest.fromJson(Map<String, Object?> json) => _$InvoiceOpeningBalanceRequestFromJson(json);
}
