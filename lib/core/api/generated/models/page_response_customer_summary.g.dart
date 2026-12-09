// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_customer_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PageResponseCustomerSummary _$PageResponseCustomerSummaryFromJson(Map<String, dynamic> json) =>
    _PageResponseCustomerSummary(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => CustomerSummary.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
      totalElements: (json['totalElements'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PageResponseCustomerSummaryToJson(_PageResponseCustomerSummary instance) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'size': instance.size,
  'totalElements': instance.totalElements,
  'totalPages': instance.totalPages,
};
