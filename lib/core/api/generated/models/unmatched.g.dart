// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'unmatched.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Unmatched _$UnmatchedFromJson(Map<String, dynamic> json) => _Unmatched(
  asOf: json['asOf'] as String?,
  openClaims: (json['openClaims'] as List<dynamic>?)
      ?.map((e) => UnmatchedClaimRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  openClaimsTotal: (json['openClaimsTotal'] as num?)?.toInt(),
  unappliedPayments: (json['unappliedPayments'] as List<dynamic>?)
      ?.map((e) => UnmatchedPaymentRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  unappliedTotal: (json['unappliedTotal'] as num?)?.toInt(),
  unassignedBankCredits: (json['unassignedBankCredits'] as List<dynamic>?)
      ?.map((e) => UnmatchedBankCreditRow.fromJson(e as Map<String, dynamic>))
      .toList(),
  unassignedTotal: (json['unassignedTotal'] as num?)?.toInt(),
);

Map<String, dynamic> _$UnmatchedToJson(_Unmatched instance) => <String, dynamic>{
  'asOf': instance.asOf,
  'openClaims': instance.openClaims,
  'openClaimsTotal': instance.openClaimsTotal,
  'unappliedPayments': instance.unappliedPayments,
  'unappliedTotal': instance.unappliedTotal,
  'unassignedBankCredits': instance.unassignedBankCredits,
  'unassignedTotal': instance.unassignedTotal,
};
