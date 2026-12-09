// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_business_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateBusinessRequest _$CreateBusinessRequestFromJson(
  Map<String, dynamic> json,
) => _CreateBusinessRequest(
  name: json['name'] as String,
  timezone: json['timezone'] as String?,
  timezoneKnown: json['timezoneKnown'] as bool?,
);

Map<String, dynamic> _$CreateBusinessRequestToJson(
  _CreateBusinessRequest instance,
) => <String, dynamic>{
  'name': instance.name,
  'timezone': instance.timezone,
  'timezoneKnown': instance.timezoneKnown,
};
