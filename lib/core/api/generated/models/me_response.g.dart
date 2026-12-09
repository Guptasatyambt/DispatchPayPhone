// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'me_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MeResponse _$MeResponseFromJson(Map<String, dynamic> json) => _MeResponse(
  email: json['email'] as String?,
  memberships: (json['memberships'] as List<dynamic>?)
      ?.map((e) => MembershipSummary.fromJson(e as Map<String, dynamic>))
      .toList(),
  mobile: json['mobile'] as String?,
  profileComplete: json['profileComplete'] as bool?,
  userId: json['userId'] as String?,
);

Map<String, dynamic> _$MeResponseToJson(_MeResponse instance) =>
    <String, dynamic>{
      'email': instance.email,
      'memberships': instance.memberships,
      'mobile': instance.mobile,
      'profileComplete': instance.profileComplete,
      'userId': instance.userId,
    };
