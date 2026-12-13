// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cursor_page_allocation_detail_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CursorPageAllocationDetailView _$CursorPageAllocationDetailViewFromJson(Map<String, dynamic> json) =>
    _CursorPageAllocationDetailView(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => AllocationDetailView.fromJson(e as Map<String, dynamic>))
          .toList(),
      nextCursor: json['nextCursor'] as String?,
    );

Map<String, dynamic> _$CursorPageAllocationDetailViewToJson(_CursorPageAllocationDetailView instance) =>
    <String, dynamic>{'items': instance.items, 'nextCursor': instance.nextCursor};
