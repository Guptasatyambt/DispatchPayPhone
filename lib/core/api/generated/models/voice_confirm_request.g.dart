// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'voice_confirm_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_VoiceConfirmRequest _$VoiceConfirmRequestFromJson(Map<String, dynamic> json) =>
    _VoiceConfirmRequest(hash: json['hash'] as String?, revision: (json['revision'] as num?)?.toInt());

Map<String, dynamic> _$VoiceConfirmRequestToJson(_VoiceConfirmRequest instance) => <String, dynamic>{
  'hash': instance.hash,
  'revision': instance.revision,
};
