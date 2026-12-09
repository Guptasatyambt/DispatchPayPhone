// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'revoke_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RevokeRequest _$RevokeRequestFromJson(Map<String, dynamic> json) =>
    _RevokeRequest(
      scope: RevokeRequestScope.fromJson(json['scope'] as String),
      sessionId: json['sessionId'] as String?,
      sessionIdMatchingScope: json['sessionIdMatchingScope'] as bool?,
    );

Map<String, dynamic> _$RevokeRequestToJson(_RevokeRequest instance) =>
    <String, dynamic>{
      'scope': instance.scope,
      'sessionId': instance.sessionId,
      'sessionIdMatchingScope': instance.sessionIdMatchingScope,
    };
