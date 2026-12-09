// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'invoice_summary.dart';

part 'invoice_suggestion.freezed.dart';
part 'invoice_suggestion.g.dart';

/// What a dispatch's outstanding quantities are worth at its order's prices, to help enter the.
///  invoice; <code>null</code> amounts for a direct dispatch, which has no prices.
@Freezed()
abstract class InvoiceSuggestion with _$InvoiceSuggestion {
  const factory InvoiceSuggestion({
    int? discountAmount,
    String? dispatchId,
    String? dispatchNumber,
    int? goodsAmount,
    List<InvoiceSummary>? linkedInvoices,
    String? orderId,
    int? taxAmount,
  }) = _InvoiceSuggestion;
  
  factory InvoiceSuggestion.fromJson(Map<String, Object?> json) => _$InvoiceSuggestionFromJson(json);
}
