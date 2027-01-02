// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'line_batch_view.freezed.dart';
part 'line_batch_view.g.dart';

/// A batch of a dispatch line; quantities in the base unit.
@Freezed()
abstract class LineBatchView with _$LineBatchView {
  const factory LineBatchView({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    String? batchId,
    String? batchNumber,
    String? expiryDate,

    /// chosen on the draft, rather than by confirmation
    bool? picked,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? returnedQuantity,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? reversedQuantity,
  }) = _LineBatchView;

  factory LineBatchView.fromJson(Map<String, Object?> json) => _$LineBatchViewFromJson(json);
}
