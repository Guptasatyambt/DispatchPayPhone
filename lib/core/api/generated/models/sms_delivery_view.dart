// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'attempt_view.dart';
import 'sms_delivery_view_status.dart';

part 'sms_delivery_view.freezed.dart';
part 'sms_delivery_view.g.dart';

@Freezed()
abstract class SmsDeliveryView with _$SmsDeliveryView {
  const factory SmsDeliveryView({
    List<AttemptView>? attemptLog,
    int? attempts,
    DateTime? createdAt,
    String? customerId,
    String? customerName,
    String? id,
    String? invoiceId,
    String? invoiceNumber,
    String? lastError,
    DateTime? nextAttemptAt,
    int? offsetDays,
    String? phone,
    String? plannedFor,
    String? providerMessageId,
    String? providerStatus,

    /// why it is HELD (<code>QUIET_HOURS</code>, <code>DAILY_LIMIT</code>) or SKIPPED (<code>PAID</code>,.
    ///                <code>NO_CONSENT</code>, <code>NO_PERMISSION</code>, ...).
    String? reason,
    String? ruleId,
    String? ruleName,
    DateTime? sentAt,
    SmsDeliveryViewStatus? status,
    DateTime? updatedAt,
  }) = _SmsDeliveryView;

  factory SmsDeliveryView.fromJson(Map<String, Object?> json) => _$SmsDeliveryViewFromJson(json);
}
