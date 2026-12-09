// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'document_line_view.freezed.dart';
part 'document_line_view.g.dart';

@Freezed()
abstract class DocumentLineView with _$DocumentLineView {
  const factory DocumentLineView({
    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? balanceAfter,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? baseQuantity,
    String? baseUnit,
    int? line,
    String? movementId,
    String? productId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
    String? sku,
    String? unit,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? unitFactor,
  }) = _DocumentLineView;
  
  factory DocumentLineView.fromJson(Map<String, Object?> json) => _$DocumentLineViewFromJson(json);
}
