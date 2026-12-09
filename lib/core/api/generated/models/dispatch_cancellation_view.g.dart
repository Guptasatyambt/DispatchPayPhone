// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'dispatch_cancellation_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_DispatchCancellationView _$DispatchCancellationViewFromJson(
  Map<String, dynamic> json,
) => _DispatchCancellationView(
  cancelledAt: json['cancelledAt'] == null
      ? null
      : DateTime.parse(json['cancelledAt'] as String),
  cancelledByMembershipId: json['cancelledByMembershipId'] as String?,
  note: json['note'] as String?,
  reason: json['reason'] == null
      ? null
      : DispatchCancellationViewReason.fromJson(json['reason'] as String),
);

Map<String, dynamic> _$DispatchCancellationViewToJson(
  _DispatchCancellationView instance,
) => <String, dynamic>{
  'cancelledAt': instance.cancelledAt?.toIso8601String(),
  'cancelledByMembershipId': instance.cancelledByMembershipId,
  'note': instance.note,
  'reason': instance.reason,
};
