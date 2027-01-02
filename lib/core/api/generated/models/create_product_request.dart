// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_product_request.freezed.dart';
part 'create_product_request.g.dart';

@Freezed()
abstract class CreateProductRequest with _$CreateProductRequest {
  const factory CreateProductRequest({
    required String baseUnit,
    required String name,
    required String sku,

    /// hold stock in batches with manufacture and expiry dates; defaults to false
    bool? batchTracked,
    String? brand,

    /// what one base unit costs in paise; needs <code>PRODUCT_COST_READ</code>
    int? buyingPrice,

    /// free text that tells similar products apart, e.g. "500 g" or "Pack of 6"
    String? packSize,

    /// selling price of one base unit in paise (integer minor units)
    int? price,
  }) = _CreateProductRequest;

  factory CreateProductRequest.fromJson(Map<String, Object?> json) => _$CreateProductRequestFromJson(json);
}
