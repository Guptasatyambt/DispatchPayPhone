// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'grants_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GrantsRequest _$GrantsRequestFromJson(Map<String, dynamic> json) =>
    _GrantsRequest(
      permissions: (json['permissions'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      version: (json['version'] as num).toInt(),
    );

Map<String, dynamic> _$GrantsRequestToJson(_GrantsRequest instance) =>
    <String, dynamic>{
      'permissions': instance.permissions,
      'version': instance.version,
    };
