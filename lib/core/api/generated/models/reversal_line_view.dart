// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'reversal_line_view.freezed.dart';
part 'reversal_line_view.g.dart';

@Freezed()
abstract class ReversalLineView with _$ReversalLineView {
  const factory ReversalLineView({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    String? dispatchLineId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
    String? unit,
  }) = _ReversalLineView;
  
  factory ReversalLineView.fromJson(Map<String, Object?> json) => _$ReversalLineViewFromJson(json);
}
