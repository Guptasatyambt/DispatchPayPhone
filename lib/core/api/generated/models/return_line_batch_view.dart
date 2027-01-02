// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'return_line_batch_view.freezed.dart';
part 'return_line_batch_view.g.dart';

/// A batch a return line came back from, in the base unit; <code>restockedQuantity</code> is <code>null</code>.
///  until inspected.
@Freezed()
abstract class ReturnLineBatchView with _$ReturnLineBatchView {
  const factory ReturnLineBatchView({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    String? batchId,
    String? batchNumber,
    String? expiryDate,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? restockedQuantity,
  }) = _ReturnLineBatchView;

  factory ReturnLineBatchView.fromJson(Map<String, Object?> json) => _$ReturnLineBatchViewFromJson(json);
}
