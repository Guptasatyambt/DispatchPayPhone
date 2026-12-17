// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'notification_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NotificationView _$NotificationViewFromJson(Map<String, dynamic> json) => _NotificationView(
  body: json['body'] as String?,
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  id: json['id'] as String?,
  readAt: json['readAt'] == null ? null : DateTime.parse(json['readAt'] as String),
  resourceId: json['resourceId'] as String?,
  resourceType: json['resourceType'] as String?,
  title: json['title'] as String?,
  type: json['type'] as String?,
);

Map<String, dynamic> _$NotificationViewToJson(_NotificationView instance) => <String, dynamic>{
  'body': instance.body,
  'createdAt': instance.createdAt?.toIso8601String(),
  'id': instance.id,
  'readAt': instance.readAt?.toIso8601String(),
  'resourceId': instance.resourceId,
  'resourceType': instance.resourceType,
  'title': instance.title,
  'type': instance.type,
};
