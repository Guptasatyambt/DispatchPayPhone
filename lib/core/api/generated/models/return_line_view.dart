// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'return_line_batch_view.dart';
import 'return_line_view_write_off_reason.dart';

part 'return_line_view.freezed.dart';
part 'return_line_view.g.dart';

/// Quantities are in <code>baseUnit</code> except <code>quantity</code> (in <code>unit</code>). Until inspected,.
///  <code>restockedQuantity</code> and <code>writtenOffQuantity</code> are <code>null</code>.
@Freezed()
abstract class ReturnLineView with _$ReturnLineView {
  const factory ReturnLineView({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    String? baseUnit,
    List<ReturnLineBatchView>? batches,
    String? dispatchLineId,
    String? id,
    int? line,
    String? productId,
    String? productName,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? restockedQuantity,
    String? sku,
    String? unit,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? unitFactor,
    ReturnLineViewWriteOffReason? writeOffReason,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? writtenOffQuantity,
  }) = _ReturnLineView;

  factory ReturnLineView.fromJson(Map<String, Object?> json) => _$ReturnLineViewFromJson(json);
}
