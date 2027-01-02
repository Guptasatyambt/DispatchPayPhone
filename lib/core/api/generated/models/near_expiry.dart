// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'near_expiry_row.dart';
import 'near_expiry_totals.dart';

part 'near_expiry.freezed.dart';
part 'near_expiry.g.dart';

@Freezed()
abstract class NearExpiry with _$NearExpiry {
  const factory NearExpiry({
    String? asOf,

    /// the window: batches expiring within this many days of <code>asOf</code> are near expiry
    int? days,
    String? godownId,
    List<NearExpiryRow>? rows,
    NearExpiryTotals? totals,
  }) = _NearExpiry;

  factory NearExpiry.fromJson(Map<String, Object?> json) => _$NearExpiryFromJson(json);
}
