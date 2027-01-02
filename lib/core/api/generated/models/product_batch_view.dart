// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'batch_cost.dart';
import 'product_warning.dart';

part 'product_batch_view.freezed.dart';
part 'product_batch_view.g.dart';

@Freezed()
abstract class ProductBatchView with _$ProductBatchView {
  const factory ProductBatchView({
    String? batchNumber,

    /// <code>null</code> unless the caller holds {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}
    BatchCost? cost,
    DateTime? createdAt,
    String? createdByMembershipId,
    String? expiryDate,
    String? id,
    String? manufactureDate,
    String? productId,
    DateTime? updatedAt,
    int? version,

    /// shown only to callers who can see the cost
    List<ProductWarning>? warnings,
  }) = _ProductBatchView;

  factory ProductBatchView.fromJson(Map<String, Object?> json) => _$ProductBatchViewFromJson(json);
}
