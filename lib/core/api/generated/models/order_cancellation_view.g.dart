// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_cancellation_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OrderCancellationView _$OrderCancellationViewFromJson(
  Map<String, dynamic> json,
) => _OrderCancellationView(
  cancelledAt: json['cancelledAt'] == null
      ? null
      : DateTime.parse(json['cancelledAt'] as String),
  cancelledByMembershipId: json['cancelledByMembershipId'] as String?,
  id: json['id'] as String?,
  lines: (json['lines'] as List<dynamic>?)
      ?.map((e) => CancellationLineView.fromJson(e as Map<String, dynamic>))
      .toList(),
  note: json['note'] as String?,
  reason: json['reason'] == null
      ? null
      : OrderCancellationViewReason.fromJson(json['reason'] as String),
);

Map<String, dynamic> _$OrderCancellationViewToJson(
  _OrderCancellationView instance,
) => <String, dynamic>{
  'cancelledAt': instance.cancelledAt?.toIso8601String(),
  'cancelledByMembershipId': instance.cancelledByMembershipId,
  'id': instance.id,
  'lines': instance.lines,
  'note': instance.note,
  'reason': instance.reason,
};
