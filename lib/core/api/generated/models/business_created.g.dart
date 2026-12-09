// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'business_created.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BusinessCreated _$BusinessCreatedFromJson(Map<String, dynamic> json) =>
    _BusinessCreated(
      createdAt: json['createdAt'] == null
          ? null
          : DateTime.parse(json['createdAt'] as String),
      id: json['id'] as String?,
      membershipId: json['membershipId'] as String?,
      name: json['name'] as String?,
      role: json['role'] as String?,
      status: json['status'] as String?,
      timezone: json['timezone'] as String?,
    );

Map<String, dynamic> _$BusinessCreatedToJson(_BusinessCreated instance) =>
    <String, dynamic>{
      'createdAt': instance.createdAt?.toIso8601String(),
      'id': instance.id,
      'membershipId': instance.membershipId,
      'name': instance.name,
      'role': instance.role,
      'status': instance.status,
      'timezone': instance.timezone,
    };
