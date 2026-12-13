// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'submit_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SubmitRequest _$SubmitRequestFromJson(Map<String, dynamic> json) => _SubmitRequest(
  asrVersion: json['asrVersion'] as String?,
  capturedAt: json['capturedAt'] as String?,
  clientOperationId: json['clientOperationId'] as String?,
  locale: json['locale'] as String?,
  transcript: json['transcript'] as String?,
);

Map<String, dynamic> _$SubmitRequestToJson(_SubmitRequest instance) => <String, dynamic>{
  'asrVersion': instance.asrVersion,
  'capturedAt': instance.capturedAt,
  'clientOperationId': instance.clientOperationId,
  'locale': instance.locale,
  'transcript': instance.transcript,
};
