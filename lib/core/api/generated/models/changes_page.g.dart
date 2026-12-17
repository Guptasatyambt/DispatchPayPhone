// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'changes_page.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ChangesPage _$ChangesPageFromJson(Map<String, dynamic> json) => _ChangesPage(
  changes: (json['changes'] as List<dynamic>?)?.map((e) => SyncChange.fromJson(e as Map<String, dynamic>)).toList(),
  hasMore: json['hasMore'] as bool?,
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$ChangesPageToJson(_ChangesPage instance) => <String, dynamic>{
  'changes': instance.changes,
  'hasMore': instance.hasMore,
  'nextCursor': instance.nextCursor,
};
