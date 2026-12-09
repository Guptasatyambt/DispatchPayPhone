// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'membership_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_MembershipSummary _$MembershipSummaryFromJson(Map<String, dynamic> json) =>
    _MembershipSummary(
      businessId: json['businessId'] as String?,
      businessName: json['businessName'] as String?,
      membershipId: json['membershipId'] as String?,
      role: json['role'] == null
          ? null
          : MembershipSummaryRole.fromJson(json['role'] as String),
      status: json['status'] as String?,
      timezone: json['timezone'] as String?,
    );

Map<String, dynamic> _$MembershipSummaryToJson(_MembershipSummary instance) =>
    <String, dynamic>{
      'businessId': instance.businessId,
      'businessName': instance.businessName,
      'membershipId': instance.membershipId,
      'role': instance.role,
      'status': instance.status,
      'timezone': instance.timezone,
    };
