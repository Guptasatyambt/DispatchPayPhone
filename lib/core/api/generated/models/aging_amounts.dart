// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'aging_amounts.freezed.dart';
part 'aging_amounts.g.dart';

/// Outstanding paise per bucket; <code>total</code> is their sum.
@Freezed()
abstract class AgingAmounts with _$AgingAmounts {
  const factory AgingAmounts({
    int? days1To30,
    int? days31To60,
    int? days61To90,
    int? daysOver90,
    int? notDue,
    int? total,
  }) = _AgingAmounts;

  factory AgingAmounts.fromJson(Map<String, Object?> json) => _$AgingAmountsFromJson(json);
}
