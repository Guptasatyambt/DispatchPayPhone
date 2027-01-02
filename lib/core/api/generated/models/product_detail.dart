// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'conversion_view.dart';
import 'product_alias_view.dart';
import 'product_cost.dart';
import 'product_warning.dart';

part 'product_detail.freezed.dart';
part 'product_detail.g.dart';

@Freezed()
abstract class ProductDetail with _$ProductDetail {
  const factory ProductDetail({
    List<ProductAliasView>? aliases,
    String? baseUnit,

    /// whether the product's stock is held in batches with manufacture and expiry dates
    bool? batchTracked,
    String? brand,
    List<ConversionView>? conversions,

    /// <code>null</code> unless the caller holds {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}
    ProductCost? cost,
    DateTime? createdAt,
    String? id,
    String? name,
    String? packSize,

    /// selling price of one base unit in paise; <code>null</code> when not set
    int? price,
    String? sku,
    String? status,
    DateTime? updatedAt,
    int? version,

    /// shown only to callers who can see the cost
    List<ProductWarning>? warnings,
  }) = _ProductDetail;

  factory ProductDetail.fromJson(Map<String, Object?> json) => _$ProductDetailFromJson(json);
}
