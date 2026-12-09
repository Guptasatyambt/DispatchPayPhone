// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'godowns_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_GodownsRequest _$GodownsRequestFromJson(Map<String, dynamic> json) =>
    _GodownsRequest(
      godownIds: (json['godownIds'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
      version: (json['version'] as num).toInt(),
    );

Map<String, dynamic> _$GodownsRequestToJson(_GodownsRequest instance) =>
    <String, dynamic>{
      'godownIds': instance.godownIds,
      'version': instance.version,
    };
