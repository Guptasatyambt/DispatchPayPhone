// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'audit_summary.dart';
import 'dispatch_cancellation_view.dart';
import 'dispatch_customer_ref.dart';
import 'dispatch_expiry_warning.dart';
import 'dispatch_line_view.dart';
import 'dispatch_view_status.dart';
import 'return_ref.dart';
import 'reversal_view.dart';

part 'dispatch_view.freezed.dart';
part 'dispatch_view.g.dart';

@Freezed()
abstract class DispatchView with _$DispatchView {
  const factory DispatchView({
    DispatchCancellationView? cancellation,
    DateTime? confirmedAt,
    String? confirmedByMembershipId,
    DateTime? createdAt,
    String? createdByMembershipId,
    DispatchCustomerRef? customer,

    /// the business date goods left; the confirmation date unless set (calendar date, yyyy-MM-dd)
    String? dispatchDate,
    String? driverName,
    String? driverPhone,
    String? godownId,
    String? godownName,

    /// who did what to the dispatch, oldest first
    List<AuditSummary>? history,
    String? id,
    List<DispatchLineView>? lines,
    String? note,

    /// assigned at confirmation
    String? number,
    String? orderId,
    String? orderNumber,
    List<ReturnRef>? returns,
    List<ReversalView>? reversals,

    /// when a confirmed dispatch stops being reversible; <code>null</code> without a window
    DateTime? reversibleUntil,
    DispatchViewStatus? status,
    String? transportReference,
    DateTime? updatedAt,
    String? updatedByMembershipId,
    String? vehicleNumber,
    int? version,

    /// batches that expired or expire soon: on a draft as of today, once confirmed as.
    ///                         of the dispatch date.
    List<DispatchExpiryWarning>? warnings,
  }) = _DispatchView;

  factory DispatchView.fromJson(Map<String, Object?> json) => _$DispatchViewFromJson(json);
}
