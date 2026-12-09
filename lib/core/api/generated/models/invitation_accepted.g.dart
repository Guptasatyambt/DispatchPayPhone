// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitation_accepted.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvitationAccepted _$InvitationAcceptedFromJson(Map<String, dynamic> json) =>
    _InvitationAccepted(
      businessId: json['businessId'] as String?,
      businessName: json['businessName'] as String?,
      membershipId: json['membershipId'] as String?,
      role: json['role'] == null
          ? null
          : InvitationAcceptedRole.fromJson(json['role'] as String),
      status: json['status'] as String?,
    );

Map<String, dynamic> _$InvitationAcceptedToJson(_InvitationAccepted instance) =>
    <String, dynamic>{
      'businessId': instance.businessId,
      'businessName': instance.businessName,
      'membershipId': instance.membershipId,
      'role': instance.role,
      'status': instance.status,
    };
