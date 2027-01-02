// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_batch_balance_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PageResponseBatchBalanceView _$PageResponseBatchBalanceViewFromJson(Map<String, dynamic> json) =>
    _PageResponseBatchBalanceView(
      items: (json['items'] as List<dynamic>?)
          ?.map((e) => BatchBalanceView.fromJson(e as Map<String, dynamic>))
          .toList(),
      page: (json['page'] as num?)?.toInt(),
      size: (json['size'] as num?)?.toInt(),
      totalElements: (json['totalElements'] as num?)?.toInt(),
      totalPages: (json['totalPages'] as num?)?.toInt(),
    );

Map<String, dynamic> _$PageResponseBatchBalanceViewToJson(_PageResponseBatchBalanceView instance) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'size': instance.size,
  'totalElements': instance.totalElements,
  'totalPages': instance.totalPages,
};
