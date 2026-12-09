// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'customer_summary.dart';

part 'page_response_customer_summary.freezed.dart';
part 'page_response_customer_summary.g.dart';

/// Stable page envelope; never serialize Spring Data's <code>Page</code> directly.
@Freezed()
abstract class PageResponseCustomerSummary with _$PageResponseCustomerSummary {
  const factory PageResponseCustomerSummary({
    List<CustomerSummary>? items,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
  }) = _PageResponseCustomerSummary;

  factory PageResponseCustomerSummary.fromJson(Map<String, Object?> json) =>
      _$PageResponseCustomerSummaryFromJson(json);
}
