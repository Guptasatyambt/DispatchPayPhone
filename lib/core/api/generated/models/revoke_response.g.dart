// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revoke_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RevokeResponse _$RevokeResponseFromJson(Map<String, dynamic> json) =>
    _RevokeResponse(
      revokedSessionIds: (json['revokedSessionIds'] as List<dynamic>?)
          ?.map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$RevokeResponseToJson(_RevokeResponse instance) =>
    <String, dynamic>{'revokedSessionIds': instance.revokedSessionIds};
