// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'opening_balance.freezed.dart';
part 'opening_balance.g.dart';

@Freezed()
abstract class OpeningBalance with _$OpeningBalance {
  const factory OpeningBalance({
    /// paise owed, greater than zero
    int? amount,
    String? asOfDate,
  }) = _OpeningBalance;
  
  factory OpeningBalance.fromJson(Map<String, Object?> json) => _$OpeningBalanceFromJson(json);
}
