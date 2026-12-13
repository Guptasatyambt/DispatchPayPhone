// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'cash_receipt_reversal_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CashReceiptReversalView _$CashReceiptReversalViewFromJson(Map<String, dynamic> json) => _CashReceiptReversalView(
  reason: json['reason'] as String?,
  reversedAt: json['reversedAt'] == null ? null : DateTime.parse(json['reversedAt'] as String),
  reversedByMembershipId: json['reversedByMembershipId'] as String?,
  reversedOn: json['reversedOn'] as String?,
);

Map<String, dynamic> _$CashReceiptReversalViewToJson(_CashReceiptReversalView instance) => <String, dynamic>{
  'reason': instance.reason,
  'reversedAt': instance.reversedAt?.toIso8601String(),
  'reversedByMembershipId': instance.reversedByMembershipId,
  'reversedOn': instance.reversedOn,
};
