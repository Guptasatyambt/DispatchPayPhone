// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_worker_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PageResponseWorkerSummary _$PageResponseWorkerSummaryFromJson(
  Map<String, dynamic> json,
) => _PageResponseWorkerSummary(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => WorkerSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  page: (json['page'] as num?)?.toInt(),
  size: (json['size'] as num?)?.toInt(),
  totalElements: (json['totalElements'] as num?)?.toInt(),
  totalPages: (json['totalPages'] as num?)?.toInt(),
);

Map<String, dynamic> _$PageResponseWorkerSummaryToJson(
  _PageResponseWorkerSummary instance,
) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'size': instance.size,
  'totalElements': instance.totalElements,
  'totalPages': instance.totalPages,
};
