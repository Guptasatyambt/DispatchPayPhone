// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'permissions_response.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_PermissionsResponse _$PermissionsResponseFromJson(Map<String, dynamic> json) =>
    _PermissionsResponse(
      businessId: json['businessId'] as String?,
      godownScope: json['godownScope'] == null
          ? null
          : GodownScope.fromJson(json['godownScope'] as Map<String, dynamic>),
      membershipId: json['membershipId'] as String?,
      permissions: (json['permissions'] as List<dynamic>?)
          ?.map((e) => PermissionsResponsePermissions.fromJson(e as String))
          .toList(),
      role: json['role'] == null
          ? null
          : PermissionsResponseRole.fromJson(json['role'] as String),
    );

Map<String, dynamic> _$PermissionsResponseToJson(
  _PermissionsResponse instance,
) => <String, dynamic>{
  'businessId': instance.businessId,
  'godownScope': instance.godownScope,
  'membershipId': instance.membershipId,
  'permissions': instance.permissions,
  'role': instance.role,
};
