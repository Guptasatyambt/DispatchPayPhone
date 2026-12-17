// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_settings_request.freezed.dart';
part 'reminder_settings_request.g.dart';

@Freezed()
abstract class ReminderSettingsRequest with _$ReminderSettingsRequest {
  const factory ReminderSettingsRequest({
    String? quietEnd,

    /// e.g. <code>21:00</code>; @param quietEnd e.g. <code>09:00</code> (business time zone)
    String? quietStart,
  }) = _ReminderSettingsRequest;

  factory ReminderSettingsRequest.fromJson(Map<String, Object?> json) => _$ReminderSettingsRequestFromJson(json);
}
