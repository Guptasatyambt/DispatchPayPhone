// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'matching_decision_request.freezed.dart';
part 'matching_decision_request.g.dart';

@Freezed()
abstract class MatchingDecisionRequest with _$MatchingDecisionRequest {
  const factory MatchingDecisionRequest({
    /// when approving, like 2026-12-01; today when omitted
    String? allocatedOn,

    /// paise to allocate when approving; the suggested amount when omitted
    int? amount,

    /// <code>APPROVE</code> (allocates) or <code>REJECT</code>
    String? decision,
    String? invoiceId,

    /// required when rejecting
    String? reason,
  }) = _MatchingDecisionRequest;

  factory MatchingDecisionRequest.fromJson(Map<String, Object?> json) => _$MatchingDecisionRequestFromJson(json);
}
