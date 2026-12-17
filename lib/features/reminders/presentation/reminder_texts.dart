import 'package:flutter/material.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/ui/value_text.dart';
import '../data/reminders_repository.dart';

/// When a reminder goes, relative to the due date: "3 days before", "on the due date", "7 days after".
String offsetLabel(AppLocalizations l10n, int days) => switch (days) {
  0 => l10n.reminderOnDueDate,
  < 0 => l10n.reminderDaysBefore(-days),
  _ => l10n.reminderDaysAfter(days),
};

String offsetsLabel(AppLocalizations l10n, List<int>? offsets) =>
    [for (final d in offsets ?? const <int>[]) offsetLabel(l10n, d)].join(', ');

String consentSourceLabel(AppLocalizations l10n, String? source) => switch (source) {
  'VERBAL' => l10n.consentSourceVerbal,
  'WRITTEN' => l10n.consentSourceWritten,
  'APP' => l10n.consentSourceApp,
  _ => source ?? '',
};

(String, StatusTone) deliveryState(AppLocalizations l10n, String? status) => switch (DeliveryStatus.fromWire(status)) {
  DeliveryStatus.planned => (l10n.deliveryStatusPlanned, StatusTone.info),
  DeliveryStatus.held => (l10n.deliveryStatusHeld, StatusTone.warning),
  DeliveryStatus.sending => (l10n.deliveryStatusSending, StatusTone.info),
  DeliveryStatus.retrying => (l10n.deliveryStatusRetrying, StatusTone.warning),
  DeliveryStatus.sent => (l10n.deliveryStatusSent, StatusTone.success),
  DeliveryStatus.dead => (l10n.deliveryStatusDead, StatusTone.danger),
  DeliveryStatus.skipped => (l10n.deliveryStatusSkipped, StatusTone.neutral),
  null => (status ?? '', StatusTone.neutral),
};

/// Why a reminder is held or was skipped.
String deliveryReason(AppLocalizations l10n, String reason) => switch (reason) {
  'QUIET_HOURS' => l10n.deliveryReasonQuietHours,
  'DAILY_LIMIT' => l10n.deliveryReasonDailyLimit,
  'RULE_INACTIVE' => l10n.deliveryReasonRuleOff,
  'NO_PERMISSION' => l10n.deliveryReasonNoPermission,
  'INVOICE_NOT_OPEN' => l10n.deliveryReasonInvoiceClosed,
  'PAID' => l10n.deliveryReasonPaid,
  'BELOW_MINIMUM' => l10n.deliveryReasonBelowMinimum,
  'NO_CONSENT' => l10n.deliveryReasonNoConsent,
  'NO_PHONE' => l10n.deliveryReasonNoPhone,
  'INVALID_PHONE' => l10n.deliveryReasonInvalidPhone,
  _ => reason,
};

/// How one send attempt went.
String attemptOutcome(AppLocalizations l10n, String? outcome) => switch (outcome) {
  'SENT' => l10n.deliveryStatusSent,
  'RETRYABLE' => l10n.deliveryAttemptRetryable,
  'FAILED' => l10n.deliveryAttemptFailed,
  _ => outcome ?? '',
};

String quietHoursLabel(BuildContext context, QuietHours? hours) {
  final l10n = context.l10n;
  if (hours == null || hours.start == hours.end) return l10n.remindersNoQuiet;
  final localizations = MaterialLocalizations.of(context);
  return l10n.remindersQuietBetween(
    localizations.formatTimeOfDay(hours.start),
    localizations.formatTimeOfDay(hours.end),
  );
}
