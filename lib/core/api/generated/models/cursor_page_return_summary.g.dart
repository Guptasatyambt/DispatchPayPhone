// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_return_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageReturnSummary _$CursorPageReturnSummaryFromJson(
  Map<String, dynamic> json,
) => _CursorPageReturnSummary(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => ReturnSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CursorPageReturnSummaryToJson(
  _CursorPageReturnSummary instance,
) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
