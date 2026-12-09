// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'reversal_line_view.dart';
import 'reversal_view_reason.dart';

part 'reversal_view.freezed.dart';
part 'reversal_view.g.dart';

@Freezed()
abstract class ReversalView with _$ReversalView {
  const factory ReversalView({
    String? id,
    List<ReversalLineView>? lines,
    String? note,
    ReversalViewReason? reason,
    DateTime? reversedAt,
    String? reversedByMembershipId,
  }) = _ReversalView;
  
  factory ReversalView.fromJson(Map<String, Object?> json) => _$ReversalViewFromJson(json);
}
