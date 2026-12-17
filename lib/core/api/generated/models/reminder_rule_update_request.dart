// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_rule_update_request.freezed.dart';
part 'reminder_rule_update_request.g.dart';

/// Omitted fields are unchanged; <code>version</code> is required.
@Freezed()
abstract class ReminderRuleUpdateRequest with _$ReminderRuleUpdateRequest {
  const factory ReminderRuleUpdateRequest({
    bool? active,
    int? minAmount,
    String? name,
    List<int>? offsets,
    String? templateId,
    int? version,
  }) = _ReminderRuleUpdateRequest;

  factory ReminderRuleUpdateRequest.fromJson(Map<String, Object?> json) => _$ReminderRuleUpdateRequestFromJson(json);
}
