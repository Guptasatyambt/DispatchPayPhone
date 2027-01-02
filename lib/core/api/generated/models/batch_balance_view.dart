// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'batch_ref.dart';

part 'batch_balance_view.freezed.dart';
part 'batch_balance_view.g.dart';

@Freezed()
abstract class BatchBalanceView with _$BatchBalanceView {
  const factory BatchBalanceView({
    String? baseUnit,
    BatchRef? batch,
    String? godownId,
    String? godownName,
    String? productId,
    String? productName,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
    String? sku,
    DateTime? updatedAt,
  }) = _BatchBalanceView;

  factory BatchBalanceView.fromJson(Map<String, Object?> json) => _$BatchBalanceViewFromJson(json);
}
