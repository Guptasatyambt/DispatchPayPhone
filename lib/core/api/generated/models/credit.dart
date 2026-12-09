// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'credit.freezed.dart';
part 'credit.g.dart';

@Freezed()
abstract class Credit with _$Credit {
  const factory Credit({
    /// in paise; <code>null</code> when no limit has been set
    int? creditLimit,
    int? paymentTermsDays,
  }) = _Credit;
  
  factory Credit.fromJson(Map<String, Object?> json) => _$CreditFromJson(json);
}
