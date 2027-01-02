// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_summary.freezed.dart';
part 'product_summary.g.dart';

/// A search candidate. <code>matchedAliases</code> shows which approved aliases matched the query;.
///  <code>price</code> is per base unit in paise. <code>batchTracked</code> products hold stock in batches.
@Freezed()
abstract class ProductSummary with _$ProductSummary {
  const factory ProductSummary({
    String? baseUnit,
    bool? batchTracked,
    String? brand,
    String? id,
    List<String>? matchedAliases,
    String? name,
    String? packSize,
    int? price,
    String? sku,
    String? status,
  }) = _ProductSummary;

  factory ProductSummary.fromJson(Map<String, Object?> json) => _$ProductSummaryFromJson(json);
}
