// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_feed.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationFeed _$NotificationFeedFromJson(Map<String, dynamic> json) => _NotificationFeed(
  channel: json['channel'] == null ? null : NotificationFeedChannel.fromJson(json['channel'] as String),
  deliveries: (json['deliveries'] as List<dynamic>?)
      ?.map((e) => SmsDeliveryView.fromJson(e as Map<String, dynamic>))
      .toList(),
  items: (json['items'] as List<dynamic>?)?.map((e) => NotificationView.fromJson(e as Map<String, dynamic>)).toList(),
  nextCursor: json['nextCursor'] as String?,
  unreadCount: (json['unreadCount'] as num?)?.toInt(),
);

Map<String, dynamic> _$NotificationFeedToJson(_NotificationFeed instance) => <String, dynamic>{
  'channel': instance.channel,
  'deliveries': instance.deliveries,
  'items': instance.items,
  'nextCursor': instance.nextCursor,
  'unreadCount': instance.unreadCount,
};
