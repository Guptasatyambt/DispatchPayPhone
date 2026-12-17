import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m13_reports_exports_reminders_client.dart';
import '../../../core/api/generated/models/notification_view.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';

/// What an in-app notification is about.
abstract final class NotificationType {
  static const invoicePricePending = 'INVOICE_PRICE_PENDING';
  static const dispatchNotInvoiced = 'DISPATCH_NOT_INVOICED';
  static const creditNotePending = 'CREDIT_NOTE_PENDING';
}

/// The kind of record a notification points at (`resourceType`).
abstract final class NotificationResource {
  static const invoice = 'invoice';
  static const dispatch = 'dispatch';
  static const creditNote = 'credit_note';
}

/// The signed-in member's in-app notifications in the selected business
/// (backend module M13). Each member sees only their own; reading needs no
/// permission. Marking read is idempotent, so no `Idempotency-Key` is sent.
class NotificationsRepository {
  NotificationsRepository(this._api);

  final M13ReportsExportsRemindersClient _api;

  static const pageSize = 30;

  Future<PageChunk<NotificationView>> notifications(String? next, {bool unreadOnly = false}) async {
    final feed = await _api.notificationList(size: pageSize, cursor: next, unread: unreadOnly);
    return PageChunk.fromCursor(feed.items ?? const [], nextCursor: feed.nextCursor);
  }

  /// How many of the member's notifications are unread.
  Future<int> unreadCount() async {
    final feed = await _api.notificationList(size: 1, unread: true);
    return feed.unreadCount ?? 0;
  }

  Future<NotificationView> markRead(String id) => _api.notificationMarkRead(id: id);

  /// Marks every notification read; returns how many were unread.
  Future<int> markAllRead() async => (await _api.notificationMarkAllRead()).marked ?? 0;
}

final notificationsRepositoryProvider = Provider<NotificationsRepository>(
  (ref) => NotificationsRepository(ref.watch(apiProvider).m13ReportsExportsReminders),
);

/// The member's unread count, reloaded for each business. Refresh it after
/// anything that may notify (confirming a dispatch, pricing an invoice,
/// inspecting a return) and when the app comes back.
final unreadNotificationsProvider = FutureProvider<int>((ref) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(notificationsRepositoryProvider).unreadCount();
}, retry: noAutomaticRetry);
