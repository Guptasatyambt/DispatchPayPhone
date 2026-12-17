// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sms_consent_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SmsConsentRequest _$SmsConsentRequestFromJson(Map<String, dynamic> json) => _SmsConsentRequest(
  consent: json['consent'] as String?,
  note: json['note'] as String?,
  source: json['source'] as String?,
);

Map<String, dynamic> _$SmsConsentRequestToJson(_SmsConsentRequest instance) => <String, dynamic>{
  'consent': instance.consent,
  'note': instance.note,
  'source': instance.source,
};
