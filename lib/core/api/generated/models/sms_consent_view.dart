// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'sms_consent_view_consent.dart';
import 'sms_consent_view_source.dart';

part 'sms_consent_view.freezed.dart';
part 'sms_consent_view.g.dart';

@Freezed()
abstract class SmsConsentView with _$SmsConsentView {
  const factory SmsConsentView({
    SmsConsentViewConsent? consent,
    String? customerId,
    String? customerName,
    bool? hasPhone,
    String? note,
    DateTime? recordedAt,
    String? recordedByMembershipId,
    SmsConsentViewSource? source,
  }) = _SmsConsentView;

  factory SmsConsentView.fromJson(Map<String, Object?> json) => _$SmsConsentViewFromJson(json);
}
