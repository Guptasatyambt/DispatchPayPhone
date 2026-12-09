// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'cancellation_line_view.freezed.dart';
part 'cancellation_line_view.g.dart';

@Freezed()
abstract class CancellationLineView with _$CancellationLineView {
  const factory CancellationLineView({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    String? orderLineId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
    String? unit,
  }) = _CancellationLineView;
  
  factory CancellationLineView.fromJson(Map<String, Object?> json) => _$CancellationLineViewFromJson(json);
}
