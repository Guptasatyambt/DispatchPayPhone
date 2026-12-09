// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'otp_request_accepted.freezed.dart';
part 'otp_request_accepted.g.dart';

/// Identical for every well-formed email; it never says whether an account exists.
@Freezed()
abstract class OtpRequestAccepted with _$OtpRequestAccepted {
  const factory OtpRequestAccepted({
    int? expiresInSeconds,
    String? message,
    int? resendAfterSeconds,
  }) = _OtpRequestAccepted;
  
  factory OtpRequestAccepted.fromJson(Map<String, Object?> json) => _$OtpRequestAcceptedFromJson(json);
}
