// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'return_customer_ref.dart';
import 'return_dispatch_ref.dart';
import 'return_summary_credit_note_decision.dart';
import 'return_summary_status.dart';

part 'return_summary.freezed.dart';
part 'return_summary.g.dart';

@Freezed()
abstract class ReturnSummary with _$ReturnSummary {
  const factory ReturnSummary({
    ReturnSummaryCreditNoteDecision? creditNoteDecision,
    ReturnCustomerRef? customer,
    ReturnDispatchRef? dispatch,
    String? godownId,
    String? godownName,
    String? id,
    DateTime? inspectedAt,
    int? lineCount,
    String? number,
    DateTime? receivedAt,
    ReturnSummaryStatus? status,
    int? version,
  }) = _ReturnSummary;
  
  factory ReturnSummary.fromJson(Map<String, Object?> json) => _$ReturnSummaryFromJson(json);
}
