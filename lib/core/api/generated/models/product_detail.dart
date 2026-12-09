// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'conversion_view.dart';
import 'product_alias_view.dart';

part 'product_detail.freezed.dart';
part 'product_detail.g.dart';

@Freezed()
abstract class ProductDetail with _$ProductDetail {
  const factory ProductDetail({
    List<ProductAliasView>? aliases,
    String? baseUnit,
    String? brand,
    List<ConversionView>? conversions,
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
  }) = _ProductDetail;
  
  factory ProductDetail.fromJson(Map<String, Object?> json) => _$ProductDetailFromJson(json);
}
