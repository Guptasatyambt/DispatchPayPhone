// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'batch_cost.freezed.dart';
part 'batch_cost.g.dart';

@Freezed()
abstract class BatchCost with _$BatchCost {
  const factory BatchCost({
    /// what one base unit of the batch cost in paise; <code>null</code> when not set
    int? buyingPrice,
  }) = _BatchCost;

  factory BatchCost.fromJson(Map<String, Object?> json) => _$BatchCostFromJson(json);
}
