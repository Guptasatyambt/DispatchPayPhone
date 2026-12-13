// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_customer_view.dart';
import 'allocation_detail_view.dart';
import 'allocation_outcome_view_from_type.dart';
import 'allocation_outcome_view_kind.dart';

part 'allocation_outcome_view.freezed.dart';
part 'allocation_outcome_view.g.dart';

/// A payment or credit note on account after allocating; amounts in paise.
@Freezed()
abstract class AllocationOutcomeView with _$AllocationOutcomeView {
  const factory AllocationOutcomeView({
    int? allocatedAmount,

    /// the allocations just made
    List<AllocationDetailView>? allocations,
    int? amount,
    AllocationCustomerView? customer,
    AllocationOutcomeViewFromType? fromType,

    /// the money record (<code>/v1/payments/{id</code>}) or the credit note
    String? id,
    AllocationOutcomeViewKind? kind,
    String? number,
    String? paymentId,
    int? unappliedAmount,
  }) = _AllocationOutcomeView;

  factory AllocationOutcomeView.fromJson(Map<String, Object?> json) => _$AllocationOutcomeViewFromJson(json);
}
