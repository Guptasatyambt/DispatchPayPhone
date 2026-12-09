// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'order_cancellation_view.dart';
import 'order_charge_view.dart';
import 'order_customer_ref.dart';
import 'order_dispatch_ref.dart';
import 'order_line_view.dart';
import 'order_view_status.dart';
import 'totals.dart';

part 'order_view.freezed.dart';
part 'order_view.g.dart';

@Freezed()
abstract class OrderView with _$OrderView {
  const factory OrderView({
    List<OrderCancellationView>? cancellations,
    List<OrderChargeView>? charges,
    DateTime? confirmedAt,
    String? confirmedByMembershipId,
    DateTime? createdAt,
    String? createdByMembershipId,
    OrderCustomerRef? customer,
    List<OrderDispatchRef>? dispatches,
    String? godownId,
    String? godownName,
    String? id,
    List<OrderLineView>? lines,
    String? note,

    /// assigned at confirmation
    String? number,
    String? promisedDate,
    String? requestedDate,

    /// the latest committed revision, 0 for a draft
    int? revision,
    OrderViewStatus? status,

    /// <code>null</code> while a draft line has no price
    Totals? totals,
    DateTime? updatedAt,
    String? updatedByMembershipId,
    int? version,
  }) = _OrderView;
  
  factory OrderView.fromJson(Map<String, Object?> json) => _$OrderViewFromJson(json);
}
