// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'totals.freezed.dart';
part 'totals.g.dart';

/// Paise. <code>total = amount - discount + tax + charges</code>; charges are dropped once the order is cancelled.
@Freezed()
abstract class Totals with _$Totals {
  const factory Totals({
    int? amount,
    int? charges,
    int? discount,
    int? tax,
    int? total,
  }) = _Totals;
  
  factory Totals.fromJson(Map<String, Object?> json) => _$TotalsFromJson(json);
}
