// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'app_config.freezed.dart';
part 'app_config.g.dart';

@Freezed()
abstract class AppConfig with _$AppConfig {
  const factory AppConfig({
    /// newest published build
    int? latestBuild,

    /// older builds get <code>426 APP_UPDATE_REQUIRED</code> on every other endpoint
    int? minSupportedBuild,

    /// where to update the app; <code>null</code> when not configured
    String? storeUrl,
  }) = _AppConfig;

  factory AppConfig.fromJson(Map<String, Object?> json) => _$AppConfigFromJson(json);
}
