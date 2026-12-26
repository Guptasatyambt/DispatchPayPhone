// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dashboard_received.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DashboardReceived _$DashboardReceivedFromJson(Map<String, dynamic> json) => _DashboardReceived(
  current: json['current'] as String?,
  daily: (json['daily'] as List<dynamic>?)
      ?.map((e) => DashboardDailyAmount.fromJson(e as Map<String, dynamic>))
      .toList(),
  previous: json['previous'] as String?,
);

Map<String, dynamic> _$DashboardReceivedToJson(_DashboardReceived instance) => <String, dynamic>{
  'current': instance.current,
  'daily': instance.daily,
  'previous': instance.previous,
};
