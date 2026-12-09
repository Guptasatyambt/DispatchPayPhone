// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'worker_summary.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_WorkerSummary _$WorkerSummaryFromJson(Map<String, dynamic> json) =>
    _WorkerSummary(
      email: json['email'] as String?,
      joinedAt: json['joinedAt'] == null
          ? null
          : DateTime.parse(json['joinedAt'] as String),
      membershipId: json['membershipId'] as String?,
      mobile: json['mobile'] as String?,
      status: json['status'] as String?,
    );

Map<String, dynamic> _$WorkerSummaryToJson(_WorkerSummary instance) =>
    <String, dynamic>{
      'email': instance.email,
      'joinedAt': instance.joinedAt?.toIso8601String(),
      'membershipId': instance.membershipId,
      'mobile': instance.mobile,
      'status': instance.status,
    };
