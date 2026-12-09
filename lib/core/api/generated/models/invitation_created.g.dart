// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'invitation_created.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_InvitationCreated _$InvitationCreatedFromJson(Map<String, dynamic> json) =>
    _InvitationCreated(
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
      status: json['status'] as String?,
    );

Map<String, dynamic> _$InvitationCreatedToJson(_InvitationCreated instance) =>
    <String, dynamic>{
      'businessId': instance.businessId,
      'businessName': instance.businessName,
      'createdAt': instance.createdAt?.toIso8601String(),
      'email': instance.email,
      'expiresAt': instance.expiresAt?.toIso8601String(),
      'id': instance.id,
      'status': instance.status,
    };
