// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dispatch_settings.freezed.dart';
part 'dispatch_settings.g.dart';

@Freezed()
abstract class DispatchSettings with _$DispatchSettings {
  const factory DispatchSettings({
    /// a batch expiring within this many days is near expiry (default 30)
    int? nearExpiryDays,

    /// days after confirmation a dispatch may be reversed; <code>null</code>: no limit
    int? reversalWindowDays,
  }) = _DispatchSettings;

  factory DispatchSettings.fromJson(Map<String, Object?> json) => _$DispatchSettingsFromJson(json);
}
