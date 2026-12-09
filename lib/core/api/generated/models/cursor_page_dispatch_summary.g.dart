// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_dispatch_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageDispatchSummary _$CursorPageDispatchSummaryFromJson(
  Map<String, dynamic> json,
) => _CursorPageDispatchSummary(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => DispatchSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CursorPageDispatchSummaryToJson(
  _CursorPageDispatchSummary instance,
) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
