// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'page_response_balance_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PageResponseBalanceView _$PageResponseBalanceViewFromJson(
  Map<String, dynamic> json,
) => _PageResponseBalanceView(
  items: (json['items'] as List<dynamic>?)
      ?.map((e) => BalanceView.fromJson(e as Map<String, dynamic>))
      .toList(),
  page: (json['page'] as num?)?.toInt(),
  size: (json['size'] as num?)?.toInt(),
  totalElements: (json['totalElements'] as num?)?.toInt(),
  totalPages: (json['totalPages'] as num?)?.toInt(),
);

Map<String, dynamic> _$PageResponseBalanceViewToJson(
  _PageResponseBalanceView instance,
) => <String, dynamic>{
  'items': instance.items,
  'page': instance.page,
  'size': instance.size,
  'totalElements': instance.totalElements,
  'totalPages': instance.totalPages,
};
