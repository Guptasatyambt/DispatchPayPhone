// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'aging_amounts.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AgingAmounts _$AgingAmountsFromJson(Map<String, dynamic> json) => _AgingAmounts(
  days1To30: (json['days1To30'] as num?)?.toInt(),
  days31To60: (json['days31To60'] as num?)?.toInt(),
  days61To90: (json['days61To90'] as num?)?.toInt(),
  daysOver90: (json['daysOver90'] as num?)?.toInt(),
  notDue: (json['notDue'] as num?)?.toInt(),
  total: (json['total'] as num?)?.toInt(),
);

Map<String, dynamic> _$AgingAmountsToJson(_AgingAmounts instance) => <String, dynamic>{
  'days1To30': instance.days1To30,
  'days31To60': instance.days31To60,
  'days61To90': instance.days61To90,
  'daysOver90': instance.daysOver90,
  'notDue': instance.notDue,
  'total': instance.total,
};
