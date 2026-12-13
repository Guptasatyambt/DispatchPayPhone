// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'rejection_view.freezed.dart';
part 'rejection_view.g.dart';

/// The latest decision on the candidate when it rejected it.
@Freezed()
abstract class RejectionView with _$RejectionView {
  const factory RejectionView({
    DateTime? decidedAt,
    String? decidedByMembershipId,
    String? decisionId,
    String? reason,
  }) = _RejectionView;

  factory RejectionView.fromJson(Map<String, Object?> json) => _$RejectionViewFromJson(json);
}
