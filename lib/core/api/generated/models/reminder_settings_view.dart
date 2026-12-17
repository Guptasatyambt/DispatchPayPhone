// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'reminder_settings_view.freezed.dart';
part 'reminder_settings_view.g.dart';

/// Times are in the business's time zone; the window may span midnight.
@Freezed()
abstract class ReminderSettingsView with _$ReminderSettingsView {
  const factory ReminderSettingsView({String? quietEnd, String? quietStart}) = _ReminderSettingsView;

  factory ReminderSettingsView.fromJson(Map<String, Object?> json) => _$ReminderSettingsViewFromJson(json);
}
