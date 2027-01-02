// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/aging.dart';
import '../models/dashboard_home.dart';
import '../models/dashboard_payments.dart';
import '../models/dashboard_sales.dart';
import '../models/export_create_request.dart';
import '../models/export_view.dart';
import '../models/near_expiry.dart';
import '../models/notification_feed.dart';
import '../models/notification_view.dart';
import '../models/read_all_response.dart';
import '../models/reminder_rule_request.dart';
import '../models/reminder_rule_update_request.dart';
import '../models/reminder_settings_request.dart';
import '../models/reminder_settings_view.dart';
import '../models/rule_view.dart';
import '../models/sms_consent_request.dart';
import '../models/sms_consent_view.dart';
import '../models/summary.dart';
import '../models/unmatched.dart';

part 'm13_reports_exports_reminders_client.g.dart';

@RestApi()
abstract class M13ReportsExportsRemindersClient {
  factory M13ReportsExportsRemindersClient(Dio dio, {String? baseUrl}) = _M13ReportsExportsRemindersClient;

  /// Returns the customer's SMS reminder consent.
  ///
  /// Returns the customer's SMS reminder consent.
  @GET('/v1/customers/{id}/sms-consent')
  Future<SmsConsentView> reminderGetConsent({@Path('id') required String id});

  /// Records the customer's SMS reminder consent (<code>OPTED_IN</code> with its source) or opt-out.
  ///
  /// Records the customer's SMS reminder consent (<code>OPTED_IN</code> with its source) or opt-out.
  @PUT('/v1/customers/{id}/sms-consent')
  Future<SmsConsentView> reminderSetConsent({
    @Path('id') required String id,
    @Body() required SmsConsentRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns work waiting (draft orders and dispatches, open, price-pending and overdue invoices, returns to.
  ///  inspect), stock counts and what customers owe and paid in the period.
  ///
  /// Returns work waiting (draft orders and dispatches, open, price-pending and overdue invoices, returns to.
  ///  inspect), stock counts and what customers owe and paid in the period.
  @GET('/v1/dashboard/home')
  Future<DashboardHome> dashboardHome({@Query('days') String? days});

  /// Returns money received in the period (with the period before and per day), what is outstanding and.
  ///  overdue, unapplied receipts and the customer most overdue.
  ///
  /// Returns money received in the period (with the period before and per day), what is outstanding and.
  ///  overdue, unapplied receipts and the customer most overdue.
  @GET('/v1/dashboard/payments')
  Future<DashboardPayments> dashboardPayments({@Query('days') String? days});

  /// Returns orders confirmed (count and value), dispatches and returns in the period against the period before.
  ///
  /// Returns orders confirmed (count and value), dispatches and returns in the period against the period before.
  @GET('/v1/dashboard/sales')
  Future<DashboardSales> dashboardSales({@Query('days') String? days});

  /// Queues a CSV export of a report (<code>202</code>); poll <code>GET /v1/exports/{id</code>} for its link.
  ///
  /// Queues a CSV export of a report (<code>202</code>); poll <code>GET /v1/exports/{id</code>} for its link.
  ///  Requires <code>EXPORT_CREATE</code> and <code>REPORT_READ</code>, checked again when the file is built.
  @POST('/v1/exports')
  Future<ExportView> reportCreateExport({
    @Body() required ExportCreateRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns an export with a short-lived download link once ready; only its requester or the owner sees it.
  ///
  /// Returns an export with a short-lived download link once ready; only its requester or the owner sees it.
  @GET('/v1/exports/{id}')
  Future<ExportView> reportGetExport({@Path('id') required String id});

  /// Lists notifications newest first with cursor pagination: the caller's in-app messages with the.
  ///  unread count, or with <code>channel=SMS</code> the business's reminder deliveries.
  ///
  /// Lists notifications newest first with cursor pagination: the caller's in-app messages with the.
  ///  unread count, or with <code>channel=SMS</code> the business's reminder deliveries.
  ///
  /// [unread] - in-app only: unread messages only.
  ///
  /// [status] - SMS only: one delivery status (PLANNED, HELD, SENDING, RETRYING, SENT, DEAD, SKIPPED).
  ///
  /// [customerId] - SMS only: one customer's deliveries.
  @GET('/v1/notifications')
  Future<NotificationFeed> notificationList({
    @Query('unread') bool? unread = false,
    @Query('size') int? size = 20,
    @Query('channel') String? channel,
    @Query('status') String? status,
    @Query('customerId') String? customerId,
    @Query('cursor') String? cursor,
  });

  /// Marks all of the caller's notifications read and returns how many were unread.
  ///
  /// Marks all of the caller's notifications read and returns how many were unread.
  @POST('/v1/notifications/read-all')
  Future<ReadAllResponse> notificationMarkAllRead();

  /// Marks one of the caller's notifications read; marking it again changes nothing.
  ///
  /// Marks one of the caller's notifications read; marking it again changes nothing.
  @POST('/v1/notifications/{id}/read')
  Future<NotificationView> notificationMarkRead({@Path('id') required String id});

  /// Lists the business's reminder rules, oldest first.
  ///
  /// Lists the business's reminder rules, oldest first.
  @GET('/v1/reminder-rules')
  Future<List<RuleView>> reminderListRules();

  /// Creates a reminder rule (<code>201</code>); reminders go out for the caller while they hold the permission.
  ///
  /// Creates a reminder rule (<code>201</code>); reminders go out for the caller while they hold the permission.
  @POST('/v1/reminder-rules')
  Future<RuleView> reminderCreateRule({
    @Body() required ReminderRuleRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a reminder rule.
  ///
  /// Returns a reminder rule.
  @GET('/v1/reminder-rules/{id}')
  Future<RuleView> reminderGetRule({@Path('id') required String id});

  /// Changes a rule (or turns it off) last read at <code>version</code>; the caller becomes the member it sends for.
  ///
  /// Changes a rule (or turns it off) last read at <code>version</code>; the caller becomes the member it sends for.
  @PATCH('/v1/reminder-rules/{id}')
  Future<RuleView> reminderUpdateRule({
    @Path('id') required String id,
    @Body() required ReminderRuleUpdateRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns the quiet hours during which no reminder is sent.
  ///
  /// Returns the quiet hours during which no reminder is sent.
  @GET('/v1/reminder-settings')
  Future<ReminderSettingsView> reminderGetSettings();

  /// Sets the quiet hours; reminders due inside them wait until they end.
  ///
  /// Sets the quiet hours; reminders due inside them wait until they end.
  @PUT('/v1/reminder-settings')
  Future<ReminderSettingsView> reminderUpdateSettings({
    @Body() required ReminderSettingsRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns outstanding amounts per customer by days past due: not due, 1-30, 31-60, 61-90 and over 90.
  ///
  /// Returns outstanding amounts per customer by days past due: not due, 1-30, 31-60, 61-90 and over 90.
  ///  Requires <code>REPORT_READ</code>.
  @GET('/v1/reports/aging')
  Future<Aging> reportAging({@Query('asOf') String? asOf});

  /// Returns batches with stock that expired by the date or expire within <code>days</code> after it (the.
  ///  business's near-expiry window by default), soonest expiry first, with stock as of the end of the.
  ///  date.
  ///
  /// Returns batches with stock that expired by the date or expire within <code>days</code> after it (the.
  ///  business's near-expiry window by default), soonest expiry first, with stock as of the end of the.
  ///  date. Workers see only their godowns; values need <code>PRODUCT_COST_READ</code>. Requires.
  ///  <code>REPORT_READ</code>.
  @GET('/v1/reports/near-expiry')
  Future<NearExpiry> reportNearExpiry({
    @Query('asOf') String? asOf,
    @Query('days') int? days,
    @Query('godownId') String? godownId,
  });

  /// Returns what customers owe as of the date: outstanding, overdue and counts.
  ///
  /// Returns what customers owe as of the date: outstanding, overdue and counts. Requires <code>REPORT_READ</code>.
  @GET('/v1/reports/summary')
  Future<Summary> reportSummary({@Query('asOf') String? asOf});

  /// Returns money not yet matched to invoices: unapplied payments, unassigned bank credits and open.
  ///  payment claims.
  ///
  /// Returns money not yet matched to invoices: unapplied payments, unassigned bank credits and open.
  ///  payment claims. Requires <code>REPORT_READ</code>.
  @GET('/v1/reports/unmatched')
  Future<Unmatched> reportUnmatched({@Query('asOf') String? asOf});
}
