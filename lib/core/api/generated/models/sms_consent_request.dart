// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'sms_consent_request.freezed.dart';
part 'sms_consent_request.g.dart';

@Freezed()
abstract class SmsConsentRequest with _$SmsConsentRequest {
  const factory SmsConsentRequest({
    /// <code>OPTED_IN</code> or <code>OPTED_OUT</code>
    String? consent,
    String? note,

    /// how the customer agreed: <code>VERBAL</code>, <code>WRITTEN</code> or <code>APP</code>; required to opt in
    String? source,
  }) = _SmsConsentRequest;

  factory SmsConsentRequest.fromJson(Map<String, Object?> json) => _$SmsConsentRequestFromJson(json);
}
