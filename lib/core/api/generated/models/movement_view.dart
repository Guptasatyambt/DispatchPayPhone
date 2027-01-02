// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'movement_actor.dart';
import 'movement_batch.dart';
import 'movement_source.dart';
import 'movement_view_type.dart';

part 'movement_view.freezed.dart';
part 'movement_view.g.dart';

@Freezed()
abstract class MovementView with _$MovementView {
  const factory MovementView({
    MovementActor? actor,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? balanceAfter,
    String? baseUnit,

    /// the batch moved; <code>null</code> without one
    MovementBatch? batch,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? batchBalanceAfter,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? enteredQuantity,
    String? enteredUnit,
    String? godownId,
    String? id,
    String? initiatorMembershipId,
    String? note,
    DateTime? postedAt,
    String? productId,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? quantity,

    /// adjustments only
    String? reason,

    /// inward documents only
    String? reference,
    String? sku,
    MovementSource? source,
    MovementViewType? type,

    /// Decimal as a plain-notation string; quantities and unit factors carry up to 13 integer and 6 fractional digits
    String? unitFactor,
  }) = _MovementView;

  factory MovementView.fromJson(Map<String, Object?> json) => _$MovementViewFromJson(json);
}
