import 'package:flutter/material.dart' show TimeOfDay;
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m13_reports_exports_reminders_client.dart';
import '../../../core/api/generated/models/reminder_rule_request.dart';
import '../../../core/api/generated/models/reminder_rule_update_request.dart';
import '../../../core/api/generated/models/reminder_settings_request.dart';
import '../../../core/api/generated/models/reminder_settings_view.dart';
import '../../../core/api/generated/models/rule_view.dart';
import '../../../core/api/generated/models/sms_consent_request.dart';
import '../../../core/api/generated/models/sms_consent_view.dart';
import '../../../core/api/generated/models/sms_delivery_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';

/// What a reminder rule must be, as the backend checks it.
abstract final class ReminderLimits {
  static const nameMax = 100;
  static const offsetsMax = 10;
  static const offsetMin = -30;
  static const offsetMax = 365;
  static const templateIdMax = 64;
  static const noteMax = 300;

  /// A DLT template id: letters, digits, dot, underscore and hyphen.
  static final templateId = RegExp(r'^[A-Za-z0-9._-]{1,64}$');
}

/// A customer's SMS consent (`consent`).
abstract final class SmsConsent {
  static const none = 'NONE';
  static const optedIn = 'OPTED_IN';
  static const optedOut = 'OPTED_OUT';
}

/// How a customer agreed to SMS reminders (`source`).
enum ConsentSource {
  verbal('VERBAL'),
  written('WRITTEN'),
  app('APP');

  const ConsentSource(this.wire);

  final String wire;
}

/// Where an SMS reminder is (`status`): planned, maybe held for quiet hours
/// or the daily limit, then sent (or retried and dead, or skipped).
enum DeliveryStatus {
  planned('PLANNED'),
  held('HELD'),
  sending('SENDING'),
  retrying('RETRYING'),
  sent('SENT'),
  dead('DEAD'),
  skipped('SKIPPED');

  const DeliveryStatus(this.wire);

  final String wire;

  static DeliveryStatus? fromWire(String? wire) => values.where((s) => s.wire == wire).firstOrNull;
}

/// Quiet hours: no reminder goes out from [start] until [end] (business time
/// zone; the window may span midnight). Equal times mean none.
typedef QuietHours = ({TimeOfDay start, TimeOfDay end});

/// `21:00` or `21:00:00` as a time of day.
TimeOfDay? parseTimeOfDay(String? wire) {
  final match = RegExp(r'^(\d{1,2}):(\d{2})').firstMatch(wire ?? '');
  if (match == null) return null;
  final hour = int.parse(match.group(1)!);
  final minute = int.parse(match.group(2)!);
  return hour < 24 && minute < 60 ? TimeOfDay(hour: hour, minute: minute) : null;
}

String timeOfDayToWire(TimeOfDay t) => '${t.hour.toString().padLeft(2, '0')}:${t.minute.toString().padLeft(2, '0')}';

/// SMS payment reminders (backend module M13): rules, quiet hours, customer
/// consent and the delivery log. All of it needs `REMINDER_MANAGE`.
class RemindersRepository {
  RemindersRepository(this._api);

  final M13ReportsExportsRemindersClient _api;

  static const pageSize = 30;

  /// The business's rules, oldest first.
  Future<List<RuleView>> rules() => _api.reminderListRules();

  Future<RuleView> createRule(ReminderRuleRequest body, CommandKey key) =>
      _api.reminderCreateRule(body: body, idempotencyKey: key.keyFor(['reminder-rule', body.toJson()]));

  /// Saves [rule] last read at its version. Every field is sent, so nothing
  /// the backend would read as "unchanged" is left out by mistake. The
  /// caller becomes the member the rule sends for.
  Future<RuleView> updateRule(
    RuleView rule, {
    required String name,
    required List<int> offsets,
    required String templateId,
    required int minAmount,
    required bool active,
    required CommandKey key,
  }) {
    final body = ReminderRuleUpdateRequest(
      version: rule.version ?? 0,
      name: name,
      offsets: offsets,
      templateId: templateId,
      minAmount: minAmount,
      active: active,
    );
    return _api.reminderUpdateRule(id: rule.id!, body: body, idempotencyKey: key.keyFor([rule.id, body.toJson()]));
  }

  Future<ReminderSettingsView> settings() => _api.reminderGetSettings();

  Future<ReminderSettingsView> setQuietHours(QuietHours hours, CommandKey key) {
    final body = ReminderSettingsRequest(
      quietStart: timeOfDayToWire(hours.start),
      quietEnd: timeOfDayToWire(hours.end),
    );
    return _api.reminderUpdateSettings(body: body, idempotencyKey: key.keyFor(['quiet-hours', body.toJson()]));
  }

  Future<SmsConsentView> consent(String customerId) => _api.reminderGetConsent(id: customerId);

  /// Records that the customer agreed to SMS reminders, and how.
  Future<SmsConsentView> optIn(String customerId, ConsentSource source, String? note, CommandKey key) =>
      _setConsent(customerId, SmsConsentRequest(consent: SmsConsent.optedIn, source: source.wire, note: note), key);

  /// Stops every reminder to the customer, including ones already planned.
  Future<SmsConsentView> optOut(String customerId, String? note, CommandKey key) =>
      _setConsent(customerId, SmsConsentRequest(consent: SmsConsent.optedOut, note: note), key);

  Future<SmsConsentView> _setConsent(String customerId, SmsConsentRequest body, CommandKey key) =>
      _api.reminderSetConsent(id: customerId, body: body, idempotencyKey: key.keyFor([customerId, body.toJson()]));

  /// The business's SMS reminders, newest first, optionally of one status or customer.
  Future<PageChunk<SmsDeliveryView>> deliveries(String? next, {DeliveryStatus? status, String? customerId}) async {
    final feed = await _api.notificationList(
      channel: 'SMS',
      unread: null,
      size: pageSize,
      cursor: next,
      status: status?.wire,
      customerId: customerId,
    );
    return PageChunk.fromCursor(feed.deliveries ?? const [], nextCursor: feed.nextCursor);
  }
}

final remindersRepositoryProvider = Provider<RemindersRepository>(
  (ref) => RemindersRepository(ref.watch(apiProvider).m13ReportsExportsReminders),
);

final reminderRulesProvider = FutureProvider.autoDispose<List<RuleView>>((ref) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(remindersRepositoryProvider).rules();
}, retry: noAutomaticRetry);

final quietHoursProvider = FutureProvider.autoDispose<QuietHours?>((ref) async {
  ref.watch(selectedBusinessProvider);
  final view = await ref.watch(remindersRepositoryProvider).settings();
  final start = parseTimeOfDay(view.quietStart);
  final end = parseTimeOfDay(view.quietEnd);
  return start == null || end == null ? null : (start: start, end: end);
}, retry: noAutomaticRetry);

final smsConsentProvider = FutureProvider.autoDispose.family<SmsConsentView, String>((ref, customerId) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(remindersRepositoryProvider).consent(customerId);
}, retry: noAutomaticRetry);
