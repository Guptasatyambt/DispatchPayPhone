// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'candidate_view_rules.dart';
import 'candidate_view_strength.dart';
import 'rejection_view.dart';

part 'candidate_view.freezed.dart';
part 'candidate_view.g.dart';

/// An open invoice proposed for the money; amounts in paise.
@Freezed()
abstract class CandidateView with _$CandidateView {
  const factory CandidateView({
    String? dueDate,
    String? invoiceDate,
    String? invoiceId,
    String? invoiceKind,

    /// <code>null</code> for an opening balance
    String? invoiceNumber,
    int? outstandingAmount,
    List<String>? reasons,

    /// <code>null</code> unless the latest decision on it rejected it
    RejectionView? rejection,
    List<CandidateViewRules>? rules,
    CandidateViewStrength? strength,

    /// what the rules suggest allocating; never more than the outstanding or the.
    ///                         record's unapplied amount.
    int? suggestedAmount,
    int? totalAmount,
  }) = _CandidateView;

  factory CandidateView.fromJson(Map<String, Object?> json) => _$CandidateViewFromJson(json);
}
