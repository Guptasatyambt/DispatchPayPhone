// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_request_accepted.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OtpRequestAccepted _$OtpRequestAcceptedFromJson(Map<String, dynamic> json) =>
    _OtpRequestAccepted(
      expiresInSeconds: (json['expiresInSeconds'] as num?)?.toInt(),
      message: json['message'] as String?,
      resendAfterSeconds: (json['resendAfterSeconds'] as num?)?.toInt(),
    );

Map<String, dynamic> _$OtpRequestAcceptedToJson(_OtpRequestAccepted instance) =>
    <String, dynamic>{
      'expiresInSeconds': instance.expiresInSeconds,
      'message': instance.message,
      'resendAfterSeconds': instance.resendAfterSeconds,
    };
