// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'notification_feed_channel.dart';
import 'notification_view.dart';
import 'sms_delivery_view.dart';

part 'notification_feed.freezed.dart';
part 'notification_feed.g.dart';

/// One page of a channel: <code>items</code> and <code>unreadCount</code> for <code>IN_APP</code>,.
///  <code>deliveries</code> for <code>SMS</code>.
@Freezed()
abstract class NotificationFeed with _$NotificationFeed {
  const factory NotificationFeed({
    NotificationFeedChannel? channel,
    List<SmsDeliveryView>? deliveries,
    List<NotificationView>? items,
    String? nextCursor,
    int? unreadCount,
  }) = _NotificationFeed;

  factory NotificationFeed.fromJson(Map<String, Object?> json) => _$NotificationFeedFromJson(json);
}
