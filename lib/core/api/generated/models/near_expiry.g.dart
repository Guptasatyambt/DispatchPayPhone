// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'near_expiry.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NearExpiry _$NearExpiryFromJson(Map<String, dynamic> json) => _NearExpiry(
  asOf: json['asOf'] as String?,
  days: (json['days'] as num?)?.toInt(),
  godownId: json['godownId'] as String?,
  rows: (json['rows'] as List<dynamic>?)?.map((e) => NearExpiryRow.fromJson(e as Map<String, dynamic>)).toList(),
  totals: json['totals'] == null ? null : NearExpiryTotals.fromJson(json['totals'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NearExpiryToJson(_NearExpiry instance) => <String, dynamic>{
  'asOf': instance.asOf,
  'days': instance.days,
  'godownId': instance.godownId,
  'rows': instance.rows,
  'totals': instance.totals,
};
