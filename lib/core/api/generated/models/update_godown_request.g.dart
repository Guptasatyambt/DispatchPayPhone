// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'update_godown_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_UpdateGodownRequest _$UpdateGodownRequestFromJson(Map<String, dynamic> json) =>
    _UpdateGodownRequest(
      name: json['name'] as String,
      version: (json['version'] as num).toInt(),
    );

Map<String, dynamic> _$UpdateGodownRequestToJson(
  _UpdateGodownRequest instance,
) => <String, dynamic>{'name': instance.name, 'version': instance.version};
