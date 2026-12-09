// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitation_created_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvitationCreatedResponse _$InvitationCreatedResponseFromJson(
  Map<String, dynamic> json,
) => _InvitationCreatedResponse(
  businessId: json['businessId'] as String?,
  businessName: json['businessName'] as String?,
  createdAt: json['createdAt'] == null
      ? null
      : DateTime.parse(json['createdAt'] as String),
  email: json['email'] as String?,
  expiresAt: json['expiresAt'] == null
      ? null
      : DateTime.parse(json['expiresAt'] as String),
  id: json['id'] as String?,
  inviteLink: json['inviteLink'] as String?,
  status: json['status'] as String?,
);

Map<String, dynamic> _$InvitationCreatedResponseToJson(
  _InvitationCreatedResponse instance,
) => <String, dynamic>{
  'businessId': instance.businessId,
  'businessName': instance.businessName,
  'createdAt': instance.createdAt?.toIso8601String(),
  'email': instance.email,
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'id': instance.id,
  'inviteLink': instance.inviteLink,
  'status': instance.status,
};
