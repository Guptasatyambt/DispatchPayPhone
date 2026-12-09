// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_movement_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageMovementView _$CursorPageMovementViewFromJson(
  Map<String, dynamic> json,
) => _CursorPageMovementView(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => MovementView.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CursorPageMovementViewToJson(
  _CursorPageMovementView instance,
) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
