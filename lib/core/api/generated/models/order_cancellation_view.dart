// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'cancellation_line_view.dart';
import 'order_cancellation_view_reason.dart';

part 'order_cancellation_view.freezed.dart';
part 'order_cancellation_view.g.dart';

@Freezed()
abstract class OrderCancellationView with _$OrderCancellationView {
  const factory OrderCancellationView({
    DateTime? cancelledAt,
    String? cancelledByMembershipId,
    String? id,
    List<CancellationLineView>? lines,
    String? note,
    OrderCancellationViewReason? reason,
  }) = _OrderCancellationView;
  
  factory OrderCancellationView.fromJson(Map<String, Object?> json) => _$OrderCancellationViewFromJson(json);
}
