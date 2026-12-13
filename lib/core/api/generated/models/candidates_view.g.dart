// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'candidates_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CandidatesView _$CandidatesViewFromJson(Map<String, dynamic> json) => _CandidatesView(
  allocatable: json['allocatable'] as bool?,
  allocatedAmount: (json['allocatedAmount'] as num?)?.toInt(),
  amount: (json['amount'] as num?)?.toInt(),
  candidates: (json['candidates'] as List<dynamic>?)
      ?.map((e) => CandidateView.fromJson(e as Map<String, dynamic>))
      .toList(),
  customer: json['customer'] == null ? null : MatchingCustomerView.fromJson(json['customer'] as Map<String, dynamic>),
  id: json['id'] as String?,
  number: json['number'] as String?,
  paymentId: json['paymentId'] as String?,
  rulesVersion: json['rulesVersion'] as String?,
  source: json['source'] == null ? null : CandidatesViewSource.fromJson(json['source'] as String),
  unappliedAmount: (json['unappliedAmount'] as num?)?.toInt(),
);

Map<String, dynamic> _$CandidatesViewToJson(_CandidatesView instance) => <String, dynamic>{
  'allocatable': instance.allocatable,
  'allocatedAmount': instance.allocatedAmount,
  'amount': instance.amount,
  'candidates': instance.candidates,
  'customer': instance.customer,
  'id': instance.id,
  'number': instance.number,
  'paymentId': instance.paymentId,
  'rulesVersion': instance.rulesVersion,
  'source': instance.source,
  'unappliedAmount': instance.unappliedAmount,
};
