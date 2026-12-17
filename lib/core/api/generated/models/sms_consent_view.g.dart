// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'sms_consent_view.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_SmsConsentView _$SmsConsentViewFromJson(Map<String, dynamic> json) => _SmsConsentView(
  consent: json['consent'] == null ? null : SmsConsentViewConsent.fromJson(json['consent'] as String),
  customerId: json['customerId'] as String?,
  customerName: json['customerName'] as String?,
  hasPhone: json['hasPhone'] as bool?,
  note: json['note'] as String?,
  recordedAt: json['recordedAt'] == null ? null : DateTime.parse(json['recordedAt'] as String),
  recordedByMembershipId: json['recordedByMembershipId'] as String?,
  source: json['source'] == null ? null : SmsConsentViewSource.fromJson(json['source'] as String),
);

Map<String, dynamic> _$SmsConsentViewToJson(_SmsConsentView instance) => <String, dynamic>{
  'consent': instance.consent,
  'customerId': instance.customerId,
  'customerName': instance.customerName,
  'hasPhone': instance.hasPhone,
  'note': instance.note,
  'recordedAt': instance.recordedAt?.toIso8601String(),
  'recordedByMembershipId': instance.recordedByMembershipId,
  'source': instance.source,
};
