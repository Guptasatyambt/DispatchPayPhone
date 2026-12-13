// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_detail_view.dart';
import 'decision_view_decision.dart';
import 'decision_view_strength.dart';

part 'decision_view.freezed.dart';
part 'decision_view.g.dart';

/// A reviewer's decision on a candidate.
@Freezed()
abstract class DecisionView with _$DecisionView {
  const factory DecisionView({
    /// the allocation the approval made (its current state)
    AllocationDetailView? allocation,

    /// paise allocated when approved
    int? amount,
    DateTime? decidedAt,
    String? decidedByMembershipId,
    DecisionViewDecision? decision,
    String? id,
    String? invoiceId,
    String? invoiceNumber,
    String? paymentId,
    String? reason,
    String? recordId,
    List<String>? rules,
    String? rulesVersion,
    DecisionViewStrength? strength,
  }) = _DecisionView;

  factory DecisionView.fromJson(Map<String, Object?> json) => _$DecisionViewFromJson(json);
}
