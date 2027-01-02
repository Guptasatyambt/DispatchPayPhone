// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'line_batch_view.dart';

part 'dispatch_line_view.freezed.dart';
part 'dispatch_line_view.g.dart';

/// Quantities are in <code>baseUnit</code> except <code>quantity</code> (in <code>unit</code>).
@Freezed()
abstract class DispatchLineView with _$DispatchLineView {
  const factory DispatchLineView({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    String? baseUnit,

    /// the batches of a batch-tracked product's line; on a draft line without.
    ///                             chosen batches, those confirmation would take now (<code>picked</code> false).
    List<LineBatchView>? batches,
    String? id,
    int? line,
    String? orderLineId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? outstandingQuantity,
    String? productId,
    String? productName,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? returnedQuantity,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? reversedQuantity,
    String? sku,
    String? unit,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? unitFactor,
  }) = _DispatchLineView;

  factory DispatchLineView.fromJson(Map<String, Object?> json) => _$DispatchLineViewFromJson(json);
}
