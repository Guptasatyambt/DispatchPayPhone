// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'near_expiry_totals.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_NearExpiryTotals _$NearExpiryTotalsFromJson(Map<String, dynamic> json) => _NearExpiryTotals(
  expiredBatches: (json['expiredBatches'] as num?)?.toInt(),
  expiredValue: (json['expiredValue'] as num?)?.toInt(),
  nearExpiryBatches: (json['nearExpiryBatches'] as num?)?.toInt(),
  nearExpiryValue: (json['nearExpiryValue'] as num?)?.toInt(),
);

Map<String, dynamic> _$NearExpiryTotalsToJson(_NearExpiryTotals instance) => <String, dynamic>{
  'expiredBatches': instance.expiredBatches,
  'expiredValue': instance.expiredValue,
  'nearExpiryBatches': instance.nearExpiryBatches,
  'nearExpiryValue': instance.nearExpiryValue,
};
