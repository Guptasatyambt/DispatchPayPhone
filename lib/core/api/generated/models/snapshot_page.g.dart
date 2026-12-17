// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'snapshot_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SnapshotPage _$SnapshotPageFromJson(Map<String, dynamic> json) => _SnapshotPage(
  changesCursor: json['changesCursor'] as String?,
  done: json['done'] as bool?,
  items: (json['items'] as List<dynamic>?)?.map((e) => SyncChange.fromJson(e as Map<String, dynamic>)).toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$SnapshotPageToJson(_SnapshotPage instance) => <String, dynamic>{
  'changesCursor': instance.changesCursor,
  'done': instance.done,
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
