// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'allocation_view.dart';
import 'clearance_view_payment_status.dart';

part 'clearance_view.freezed.dart';
part 'clearance_view.g.dart';

/// A clearance: its payment (<code>REVERSED</code> once the cheque came back after clearing) and the.
///  payment's allocations.
@Freezed()
abstract class ClearanceView with _$ClearanceView {
  const factory ClearanceView({
    List<AllocationView>? allocations,
    String? bankReference,
    DateTime? clearedAt,
    String? clearedByMembershipId,
    String? clearedOn,
    String? paymentId,
    String? paymentNumber,
    ClearanceViewPaymentStatus? paymentStatus,
    int? presentation,
  }) = _ClearanceView;

  factory ClearanceView.fromJson(Map<String, Object?> json) => _$ClearanceViewFromJson(json);
}
