// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_cost.freezed.dart';
part 'product_cost.g.dart';

@Freezed()
abstract class ProductCost with _$ProductCost {
  const factory ProductCost({
    /// what one base unit costs the business in paise; <code>null</code> when not set
    int? buyingPrice,
  }) = _ProductCost;

  factory ProductCost.fromJson(Map<String, Object?> json) => _$ProductCostFromJson(json);
}
