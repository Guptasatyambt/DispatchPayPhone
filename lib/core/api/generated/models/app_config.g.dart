// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'app_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AppConfig _$AppConfigFromJson(Map<String, dynamic> json) => _AppConfig(
  latestBuild: (json['latestBuild'] as num?)?.toInt(),
  minSupportedBuild: (json['minSupportedBuild'] as num?)?.toInt(),
  storeUrl: json['storeUrl'] as String?,
);

Map<String, dynamic> _$AppConfigToJson(_AppConfig instance) => <String, dynamic>{
  'latestBuild': instance.latestBuild,
  'minSupportedBuild': instance.minSupportedBuild,
  'storeUrl': instance.storeUrl,
};
