// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'product_summary.dart';

part 'page_response_product_summary.freezed.dart';
part 'page_response_product_summary.g.dart';

/// Stable page envelope; never serialize Spring Data's <code>Page</code> directly.
@Freezed()
abstract class PageResponseProductSummary with _$PageResponseProductSummary {
  const factory PageResponseProductSummary({
    List<ProductSummary>? items,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
  }) = _PageResponseProductSummary;
  
  factory PageResponseProductSummary.fromJson(Map<String, Object?> json) => _$PageResponseProductSummaryFromJson(json);
}
