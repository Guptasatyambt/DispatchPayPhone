// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_command_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VoiceCommandView _$VoiceCommandViewFromJson(Map<String, dynamic> json) => _VoiceCommandView(
  answer: json['answer'],
  answerError: json['answerError'] as String?,
  asrVersion: json['asrVersion'] as String?,
  capturedAt: json['capturedAt'] == null ? null : DateTime.parse(json['capturedAt'] as String),
  clientOperationId: json['clientOperationId'] as String?,
  createdAt: json['createdAt'] == null ? null : DateTime.parse(json['createdAt'] as String),
  detectedIntents: (json['detectedIntents'] as List<dynamic>?)?.map((e) => e as String).toList(),
  expiresAt: json['expiresAt'] == null ? null : DateTime.parse(json['expiresAt'] as String),
  failureCode: json['failureCode'] as String?,
  failureMessage: json['failureMessage'] as String?,
  id: json['id'] as String?,
  intent: json['intent'] as String?,
  locale: json['locale'] as String?,
  proposal: json['proposal'] == null ? null : ProposalView.fromJson(json['proposal'] as Map<String, dynamic>),
  result: json['result'] == null ? null : ResultView.fromJson(json['result'] as Map<String, dynamic>),
  status: json['status'] == null ? null : VoiceCommandViewStatus.fromJson(json['status'] as String),
  transcript: json['transcript'] as String?,
  unsupportedReason: json['unsupportedReason'] as String?,
  updatedAt: json['updatedAt'] == null ? null : DateTime.parse(json['updatedAt'] as String),
);

Map<String, dynamic> _$VoiceCommandViewToJson(_VoiceCommandView instance) => <String, dynamic>{
  'answer': instance.answer,
  'answerError': instance.answerError,
  'asrVersion': instance.asrVersion,
  'capturedAt': instance.capturedAt?.toIso8601String(),
  'clientOperationId': instance.clientOperationId,
  'createdAt': instance.createdAt?.toIso8601String(),
  'detectedIntents': instance.detectedIntents,
  'expiresAt': instance.expiresAt?.toIso8601String(),
  'failureCode': instance.failureCode,
  'failureMessage': instance.failureMessage,
  'id': instance.id,
  'intent': instance.intent,
  'locale': instance.locale,
  'proposal': instance.proposal,
  'result': instance.result,
  'status': instance.status,
  'transcript': instance.transcript,
  'unsupportedReason': instance.unsupportedReason,
  'updatedAt': instance.updatedAt?.toIso8601String(),
};
