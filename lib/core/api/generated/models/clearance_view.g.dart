// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'clearance_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClearanceView _$ClearanceViewFromJson(Map<String, dynamic> json) => _ClearanceView(
  allocations: (json['allocations'] as List<dynamic>?)
      ?.map((e) => AllocationView.fromJson(e as Map<String, dynamic>))
      .toList(),
  bankReference: json['bankReference'] as String?,
  clearedAt: json['clearedAt'] == null ? null : DateTime.parse(json['clearedAt'] as String),
  clearedByMembershipId: json['clearedByMembershipId'] as String?,
  clearedOn: json['clearedOn'] as String?,
  paymentId: json['paymentId'] as String?,
  paymentNumber: json['paymentNumber'] as String?,
  paymentStatus: json['paymentStatus'] == null
      ? null
      : ClearanceViewPaymentStatus.fromJson(json['paymentStatus'] as String),
  presentation: (json['presentation'] as num?)?.toInt(),
);

Map<String, dynamic> _$ClearanceViewToJson(_ClearanceView instance) => <String, dynamic>{
  'allocations': instance.allocations,
  'bankReference': instance.bankReference,
  'clearedAt': instance.clearedAt?.toIso8601String(),
  'clearedByMembershipId': instance.clearedByMembershipId,
  'clearedOn': instance.clearedOn,
  'paymentId': instance.paymentId,
  'paymentNumber': instance.paymentNumber,
  'paymentStatus': instance.paymentStatus,
  'presentation': instance.presentation,
};
