// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'dispatch_cancellation_view_reason.dart';

part 'dispatch_cancellation_view.freezed.dart';
part 'dispatch_cancellation_view.g.dart';

@Freezed()
abstract class DispatchCancellationView with _$DispatchCancellationView {
  const factory DispatchCancellationView({
    DateTime? cancelledAt,
    String? cancelledByMembershipId,
    String? note,
    DispatchCancellationViewReason? reason,
  }) = _DispatchCancellationView;
  
  factory DispatchCancellationView.fromJson(Map<String, Object?> json) => _$DispatchCancellationViewFromJson(json);
}
