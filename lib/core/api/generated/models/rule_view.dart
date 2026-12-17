// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'rule_view.freezed.dart';
part 'rule_view.g.dart';

@Freezed()
abstract class RuleView with _$RuleView {
  const factory RuleView({
    bool? active,
    DateTime? createdAt,
    String? id,
    String? managedByMembershipId,

    /// paise still owed for a reminder to go out
    int? minAmount,
    String? name,

    /// days relative to the due date: negative before it, 0 on it, positive after it
    List<int>? offsets,
    String? templateId,
    DateTime? updatedAt,
    int? version,
  }) = _RuleView;

  factory RuleView.fromJson(Map<String, Object?> json) => _$RuleViewFromJson(json);
}
