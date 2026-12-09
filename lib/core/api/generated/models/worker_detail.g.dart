// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worker_detail.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkerDetail _$WorkerDetailFromJson(Map<String, dynamic> json) =>
    _WorkerDetail(
      email: json['email'] as String?,
      godownScope: json['godownScope'] == null
          ? null
          : GodownScope.fromJson(json['godownScope'] as Map<String, dynamic>),
      joinedAt: json['joinedAt'] == null
          ? null
          : DateTime.parse(json['joinedAt'] as String),
      membershipId: json['membershipId'] as String?,
      mobile: json['mobile'] as String?,
      permissions: (json['permissions'] as List<dynamic>?)
          ?.map((e) => WorkerDetailPermissions.fromJson(e as String))
          .toList(),
      status: json['status'] as String?,
      version: (json['version'] as num?)?.toInt(),
    );

Map<String, dynamic> _$WorkerDetailToJson(_WorkerDetail instance) =>
    <String, dynamic>{
      'email': instance.email,
      'godownScope': instance.godownScope,
      'joinedAt': instance.joinedAt?.toIso8601String(),
      'membershipId': instance.membershipId,
      'mobile': instance.mobile,
      'permissions': instance.permissions,
      'status': instance.status,
      'version': instance.version,
    };
