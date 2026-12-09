// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'balance_view.freezed.dart';
part 'balance_view.g.dart';

@Freezed()
abstract class BalanceView with _$BalanceView {
  const factory BalanceView({
    String? baseUnit,
    String? godownId,
    String? godownName,
    String? productId,
    String? productName,
    String? productStatus,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
    String? sku,
    DateTime? updatedAt,
  }) = _BalanceView;
  
  factory BalanceView.fromJson(Map<String, Object?> json) => _$BalanceViewFromJson(json);
}
