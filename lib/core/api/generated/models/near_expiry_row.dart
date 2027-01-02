// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'near_expiry_row_status.dart';

part 'near_expiry_row.freezed.dart';
part 'near_expiry_row.g.dart';

/// A batch with stock in a godown that expired by the as-of date or expires within the window.
@Freezed()
abstract class NearExpiryRow with _$NearExpiryRow {
  const factory NearExpiryRow({
    String? baseUnit,
    String? batchId,
    String? batchNumber,

    /// from the as-of date; negative once expired
    int? daysToExpiry,
    String? expiryDate,
    String? godownId,
    String? godownName,
    String? manufactureDate,
    String? productId,
    String? productName,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,
    String? sku,
    NearExpiryRowStatus? status,

    /// quantity at the batch's buying price, in paise; <code>null</code> without a buying price or.
    ///                      without {@link Permission#PRODUCT_COST_READ Permission#PRODUCT_COST_READ}.
    int? value,
  }) = _NearExpiryRow;

  factory NearExpiryRow.fromJson(Map<String, Object?> json) => _$NearExpiryRowFromJson(json);
}
