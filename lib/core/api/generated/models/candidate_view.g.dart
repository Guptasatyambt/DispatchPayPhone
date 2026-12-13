// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'candidate_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CandidateView _$CandidateViewFromJson(Map<String, dynamic> json) => _CandidateView(
  dueDate: json['dueDate'] as String?,
  invoiceDate: json['invoiceDate'] as String?,
  invoiceId: json['invoiceId'] as String?,
  invoiceKind: json['invoiceKind'] as String?,
  invoiceNumber: json['invoiceNumber'] as String?,
  outstandingAmount: (json['outstandingAmount'] as num?)?.toInt(),
  reasons: (json['reasons'] as List<dynamic>?)?.map((e) => e as String).toList(),
  rejection: json['rejection'] == null ? null : RejectionView.fromJson(json['rejection'] as Map<String, dynamic>),
  rules: (json['rules'] as List<dynamic>?)?.map((e) => CandidateViewRules.fromJson(e as String)).toList(),
  strength: json['strength'] == null ? null : CandidateViewStrength.fromJson(json['strength'] as String),
  suggestedAmount: (json['suggestedAmount'] as num?)?.toInt(),
  totalAmount: (json['totalAmount'] as num?)?.toInt(),
);

Map<String, dynamic> _$CandidateViewToJson(_CandidateView instance) => <String, dynamic>{
  'dueDate': instance.dueDate,
  'invoiceDate': instance.invoiceDate,
  'invoiceId': instance.invoiceId,
  'invoiceKind': instance.invoiceKind,
  'invoiceNumber': instance.invoiceNumber,
  'outstandingAmount': instance.outstandingAmount,
  'reasons': instance.reasons,
  'rejection': instance.rejection,
  'rules': instance.rules,
  'strength': instance.strength,
  'suggestedAmount': instance.suggestedAmount,
  'totalAmount': instance.totalAmount,
};
