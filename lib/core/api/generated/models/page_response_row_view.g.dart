// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_row_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PageResponseRowView _$PageResponseRowViewFromJson(Map<String, dynamic> json) =>
    _PageResponseRowView(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => RowView.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
      totalElements: (json['totalElements'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PageResponseRowViewToJson(
  _PageResponseRowView instance,
) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'size': instance.size,
  'totalElements': instance.totalElements,
  'totalPages': instance.totalPages,
};
