// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'audit_summary.dart';
import 'return_customer_ref.dart';
import 'return_dispatch_ref.dart';
import 'return_line_view.dart';
import 'return_view_credit_note_decision.dart';
import 'return_view_status.dart';

part 'return_view.freezed.dart';
part 'return_view.g.dart';

@Freezed()
abstract class ReturnView with _$ReturnView {
  const factory ReturnView({
    ReturnViewCreditNoteDecision? creditNoteDecision,
    ReturnCustomerRef? customer,
    ReturnDispatchRef? dispatch,
    String? godownId,
    String? godownName,
    List<AuditSummary>? history,
    String? id,
    DateTime? inspectedAt,
    String? inspectedByMembershipId,
    String? inspectionNote,
    List<ReturnLineView>? lines,
    String? note,
    String? number,
    DateTime? receivedAt,
    String? receivedByMembershipId,
    ReturnViewStatus? status,
    DateTime? updatedAt,
    int? version,
  }) = _ReturnView;
  
  factory ReturnView.fromJson(Map<String, Object?> json) => _$ReturnViewFromJson(json);
}
