// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_view.dart';
import 'settlement_view_kind.dart';
import 'settlement_view_status.dart';

part 'settlement_view.freezed.dart';
part 'settlement_view.g.dart';

/// A payment the item settled (reversed ones too) and its allocations.
@Freezed()
abstract class SettlementView with _$SettlementView {
  const factory SettlementView({
    int? allocatedAmount,
    List<AllocationView>? allocations,
    String? customerId,
    SettlementViewKind? kind,
    String? number,
    String? paymentId,
    String? receivedOn,
    SettlementViewStatus? status,
  }) = _SettlementView;

  factory SettlementView.fromJson(Map<String, Object?> json) => _$SettlementViewFromJson(json);
}
