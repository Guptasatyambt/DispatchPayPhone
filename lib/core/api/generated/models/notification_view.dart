// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'notification_view.freezed.dart';
part 'notification_view.g.dart';

@Freezed()
abstract class NotificationView with _$NotificationView {
  const factory NotificationView({
    String? body,
    DateTime? createdAt,
    String? id,
    DateTime? readAt,
    String? resourceId,
    String? resourceType,
    String? title,
    String? type,
  }) = _NotificationView;

  factory NotificationView.fromJson(Map<String, Object?> json) => _$NotificationViewFromJson(json);
}
