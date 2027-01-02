// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'near_expiry_totals.freezed.dart';
part 'near_expiry_totals.g.dart';

/// Totals of the report. Values are in paise, <code>null</code> without {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}; rows.
///  without a buying price count as zero.
@Freezed()
abstract class NearExpiryTotals with _$NearExpiryTotals {
  const factory NearExpiryTotals({
    int? expiredBatches,
    int? expiredValue,
    int? nearExpiryBatches,
    int? nearExpiryValue,
  }) = _NearExpiryTotals;

  factory NearExpiryTotals.fromJson(Map<String, Object?> json) => _$NearExpiryTotalsFromJson(json);
}
