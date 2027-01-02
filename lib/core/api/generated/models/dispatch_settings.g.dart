// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_settings.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DispatchSettings _$DispatchSettingsFromJson(Map<String, dynamic> json) => _DispatchSettings(
  nearExpiryDays: (json['nearExpiryDays'] as num?)?.toInt(),
  reversalWindowDays: (json['reversalWindowDays'] as num?)?.toInt(),
);

Map<String, dynamic> _$DispatchSettingsToJson(_DispatchSettings instance) => <String, dynamic>{
  'nearExpiryDays': instance.nearExpiryDays,
  'reversalWindowDays': instance.reversalWindowDays,
};
