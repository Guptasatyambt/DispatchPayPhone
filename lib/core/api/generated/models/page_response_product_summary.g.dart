// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_product_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PageResponseProductSummary _$PageResponseProductSummaryFromJson(Map<String, dynamic> json) =>
    _PageResponseProductSummary(
      items: (json['items'] as List<dynamic>?)?.map((e) => ProductSummary.fromJson(e as Map<String, dynamic>)).toList(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
      totalElements: (json['totalElements'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PageResponseProductSummaryToJson(_PageResponseProductSummary instance) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'size': instance.size,
  'totalElements': instance.totalElements,
  'totalPages': instance.totalPages,
};
