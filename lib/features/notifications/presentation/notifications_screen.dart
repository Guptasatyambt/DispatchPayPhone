import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/generated/models/notification_view.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../dispatches/presentation/dispatch_detail_screen.dart';
import '../../master_data/presentation/common.dart';
import '../../receivables/data/receivables_repository.dart';
import '../../receivables/presentation/credit_detail_screen.dart';
import '../../receivables/presentation/invoice_detail_screen.dart';
import '../data/notifications_repository.dart';

/// The member's in-app notifications, newest first: all or unread only.
/// Opening one marks it read and opens the invoice, dispatch or credit note
/// it is about. Opened from the bell in the app bar, or from the menu when
/// [embedded].
class NotificationsScreen extends ConsumerStatefulWidget {
  const NotificationsScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<NotificationsScreen> createState() => _NotificationsScreenState();
}

class _NotificationsScreenState extends ConsumerState<NotificationsScreen> {
  bool _unreadOnly = false;
  int _generation = 0;
  bool _busy = false;

  void _refresh() {
    ref.invalidate(unreadNotificationsProvider);
    if (mounted) setState(() => _generation++);
  }

  /// The screen for what [n] is about, or null when the member can't open it here.
  Widget? _target(NotificationView n) {
    final id = n.resourceId;
    if (id == null) return null;
    return switch (n.resourceType) {
      NotificationResource.invoice when holds(ref, 'INVOICE_READ') => InvoiceDetailScreen(invoiceId: id),
      NotificationResource.dispatch when holds(ref, 'DISPATCH_READ') => DispatchDetailScreen(dispatchId: id),
      NotificationResource.creditNote when holds(ref, 'INVOICE_READ') || holds(ref, 'RECEIVABLE_ADJUST') =>
        CreditDetailScreen(kind: CreditKind.creditNote, creditId: id),
      _ => null,
    };
  }

  Future<void> _open(NotificationView n) async {
    if (n.readAt == null && n.id != null) {
      // Opening is what reads it; a failure here must not stop the user getting there.
      try {
        await ref.read(notificationsRepositoryProvider).markRead(n.id!);
      } on Object catch (_) {}
      _refresh();
    }
    final target = _target(n);
    if (target == null || !mounted) return;
    await pushPage<void>(context, target);
    _refresh();
  }

  Future<void> _markAllRead() async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      final marked = await ref.read(notificationsRepositoryProvider).markAllRead();
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.notificationsMarkedAll(marked))));
      _refresh();
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(failureMessage(l10n, AppFailure.from(error)))));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(notificationsRepositoryProvider);
    final unread = ref.watch(unreadNotificationsProvider).value ?? 0;
    final unreadOnly = _unreadOnly;
    final body = Column(
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(12, 8, 12, 4),
          child: Row(
            children: [
              ChoiceChip(
                label: Text(l10n.notificationsAll),
                selected: !_unreadOnly,
                onSelected: (_) => setState(() => _unreadOnly = false),
              ),
              const SizedBox(width: 8),
              ChoiceChip(
                label: Text(unread == 0 ? l10n.notificationsUnread : '${l10n.notificationsUnread} ($unread)'),
                selected: _unreadOnly,
                onSelected: (_) => setState(() => _unreadOnly = true),
              ),
              const Spacer(),
              if (unread > 0)
                TextButton(onPressed: _busy ? null : _markAllRead, child: Text(l10n.notificationsMarkAllRead)),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: RefreshIndicator(
            onRefresh: () async => _refresh(),
            child: PagedListView<NotificationView>(
              key: ValueKey((unreadOnly, _generation)),
              loader: (next) => repository.notifications(next, unreadOnly: unreadOnly),
              emptyMessage: unreadOnly ? l10n.notificationsUnreadEmpty : l10n.notificationsEmpty,
              itemBuilder: (context, n) =>
                  NotificationTile(notification: n, canOpen: _target(n) != null, onTap: () => _open(n)),
            ),
          ),
        ),
      ],
    );
    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.featureNotifications)),
      body: body,
    );
  }
}

/// One notification: unread ones in bold with a dot, then when it came.
class NotificationTile extends StatelessWidget {
  const NotificationTile({super.key, required this.notification, required this.canOpen, required this.onTap});

  final NotificationView notification;
  final bool canOpen;
  final VoidCallback onTap;

  static IconData iconOf(String? type) => switch (type) {
    NotificationType.invoicePricePending => Icons.price_change_outlined,
    NotificationType.dispatchNotInvoiced => Icons.local_shipping_outlined,
    NotificationType.creditNotePending => Icons.rule_outlined,
    _ => Icons.notifications_outlined,
  };

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final unread = notification.readAt == null;
    final at = notification.createdAt;
    return ListTile(
      onTap: onTap,
      leading: Badge(isLabelVisible: unread, smallSize: 8, child: Icon(iconOf(notification.type))),
      title: Text(
        notification.title ?? '',
        style: unread ? theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.bold) : null,
      ),
      subtitle: Text(
        [
          if (notification.body != null) notification.body!,
          if (at != null) DateFormat.yMMMd(locale).add_jm().format(at.toLocal()),
        ].join('\n'),
      ),
      isThreeLine: notification.body != null && at != null,
      trailing: canOpen ? const Icon(Icons.chevron_right) : null,
    );
  }
}

/// The bell in the app bar, with the unread count; opens the notifications.
/// The count is read again whenever the app comes back to the front.
class NotificationsBell extends ConsumerStatefulWidget {
  const NotificationsBell({super.key});

  @override
  ConsumerState<NotificationsBell> createState() => _NotificationsBellState();
}

class _NotificationsBellState extends ConsumerState<NotificationsBell> {
  late final AppLifecycleListener _lifecycle;

  @override
  void initState() {
    super.initState();
    _lifecycle = AppLifecycleListener(onResume: () => ref.invalidate(unreadNotificationsProvider));
  }

  @override
  void dispose() {
    _lifecycle.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final unread = ref.watch(unreadNotificationsProvider).value ?? 0;
    return IconButton(
      tooltip: unread == 0 ? l10n.featureNotifications : l10n.notificationsUnreadTooltip(unread),
      onPressed: () async {
        await pushPage<void>(context, const NotificationsScreen());
        ref.invalidate(unreadNotificationsProvider);
      },
      icon: Badge(
        isLabelVisible: unread > 0,
        label: Text(unread > 99 ? '99+' : '$unread'), // l10n-ignore
        child: Icon(unread > 0 ? Icons.notifications : Icons.notifications_outlined),
      ),
    );
  }
}
