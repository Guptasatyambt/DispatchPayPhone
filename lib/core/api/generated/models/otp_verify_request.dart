// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_verify_request.freezed.dart';
part 'otp_verify_request.g.dart';

@Freezed()
abstract class OtpVerifyRequest with _$OtpVerifyRequest {
  const factory OtpVerifyRequest({
    required String code,
    required String email,
    String? deviceId,
    String? deviceName,
  }) = _OtpVerifyRequest;
  
  factory OtpVerifyRequest.fromJson(Map<String, Object?> json) => _$OtpVerifyRequestFromJson(json);
}
