// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'otp_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_OtpRequest _$OtpRequestFromJson(Map<String, dynamic> json) => _OtpRequest(
  email: json['email'] as String,
  deviceId: json['deviceId'] as String?,
);

Map<String, dynamic> _$OtpRequestToJson(_OtpRequest instance) =>
    <String, dynamic>{'email': instance.email, 'deviceId': instance.deviceId};
