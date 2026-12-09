// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_order_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageOrderSummary _$CursorPageOrderSummaryFromJson(
  Map<String, dynamic> json,
) => _CursorPageOrderSummary(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => OrderSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  nextCursor: json['nextCursor'] as String?,
);

Map<String, dynamic> _$CursorPageOrderSummaryToJson(
  _CursorPageOrderSummary instance,
) => <String, dynamic>{
  'items': instance.items,
  'nextCursor': instance.nextCursor,
};
