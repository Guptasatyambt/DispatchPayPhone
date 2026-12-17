// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aging.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Aging _$AgingFromJson(Map<String, dynamic> json) => _Aging(
  asOf: json['asOf'] as String?,
  customers: (json['customers'] as List<dynamic>?)
      ?.map((e) => AgingCustomerRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  total: json['total'] == null ? null : AgingAmounts.fromJson(json['total'] as Map<String, dynamic>),
);

Map<String, dynamic> _$AgingToJson(_Aging instance) => <String, dynamic>{
  'asOf': instance.asOf,
  'customers': instance.customers,
  'total': instance.total,
};
