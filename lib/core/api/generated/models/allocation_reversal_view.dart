// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'allocation_reversal_view.freezed.dart';
part 'allocation_reversal_view.g.dart';

@Freezed()
abstract class AllocationReversalView with _$AllocationReversalView {
  const factory AllocationReversalView({
    String? reason,
    DateTime? reversedAt,
    String? reversedByMembershipId,
    String? reversedOn,
  }) = _AllocationReversalView;

  factory AllocationReversalView.fromJson(Map<String, Object?> json) => _$AllocationReversalViewFromJson(json);
}
