// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_rule_request.freezed.dart';
part 'reminder_rule_request.g.dart';

@Freezed()
abstract class ReminderRuleRequest with _$ReminderRuleRequest {
  const factory ReminderRuleRequest({
    bool? active,

    /// paise still owed for a reminder to go out; 1 when omitted
    int? minAmount,
    String? name,

    /// days relative to the due date, e.g. <code>[-3, 0, 7, 15, 30]</code>
    List<int>? offsets,

    /// the SMS provider's (DLT-registered) template; variables <code>customer</code>,.
    ///                    <code>amount</code>, <code>invoice</code>, <code>dueDate</code>, <code>business</code>.
    String? templateId,
  }) = _ReminderRuleRequest;

  factory ReminderRuleRequest.fromJson(Map<String, Object?> json) => _$ReminderRuleRequestFromJson(json);
}
