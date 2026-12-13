// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'candidate_view.dart';
import 'candidates_view_source.dart';
import 'matching_customer_view.dart';

part 'candidates_view.freezed.dart';
part 'candidates_view.g.dart';

/// The candidates of a money record; amounts in paise. Empty unless <code>allocatable</code>.
@Freezed()
abstract class CandidatesView with _$CandidatesView {
  const factory CandidatesView({
    bool? allocatable,
    int? allocatedAmount,
    int? amount,
    List<CandidateView>? candidates,
    MatchingCustomerView? customer,

    /// the cash receipt, cheque or bank credit (<code>/v1/payments/{id</code>})
    String? id,
    String? number,
    String? paymentId,
    String? rulesVersion,
    CandidatesViewSource? source,
    int? unappliedAmount,
  }) = _CandidatesView;

  factory CandidatesView.fromJson(Map<String, Object?> json) => _$CandidatesViewFromJson(json);
}
