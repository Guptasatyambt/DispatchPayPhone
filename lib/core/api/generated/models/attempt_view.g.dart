// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'attempt_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_AttemptView _$AttemptViewFromJson(Map<String, dynamic> json) => _AttemptView(
  attempt: (json['attempt'] as num?)?.toInt(),
  attemptedAt: json['attemptedAt'] == null ? null : DateTime.parse(json['attemptedAt'] as String),
  error: json['error'] as String?,
  outcome: json['outcome'] as String?,
  providerMessageId: json['providerMessageId'] as String?,
  providerStatus: json['providerStatus'] as String?,
);

Map<String, dynamic> _$AttemptViewToJson(_AttemptView instance) => <String, dynamic>{
  'attempt': instance.attempt,
  'attemptedAt': instance.attemptedAt?.toIso8601String(),
  'error': instance.error,
  'outcome': instance.outcome,
  'providerMessageId': instance.providerMessageId,
  'providerStatus': instance.providerStatus,
};
