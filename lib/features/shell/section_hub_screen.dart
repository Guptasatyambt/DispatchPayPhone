import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/generated/models/audit_event_view.dart';
import '../../core/api/generated/models/invoice_summary.dart';
import '../../core/api/generated/models/order_summary.dart';
import '../../core/api/generated/models/payment_item_view.dart';
import '../../core/features/feature_registry.dart';
import '../../core/l10n/l10n.dart';
import '../../core/tenancy/business_access.dart';
import '../../core/ui/async_views.dart';
import '../../core/ui/future_update.dart';
import '../../core/ui/paged_list.dart';
import '../audit/data/audit_repository.dart';
import '../audit/presentation/audit_screen.dart';
import '../master_data/presentation/common.dart';
import '../orders/data/order_repository.dart';
import '../orders/presentation/order_detail_screen.dart';
import '../orders/presentation/orders_screen.dart';
import '../payments/data/payments_repository.dart';
import '../payments/presentation/payments_screen.dart';
import '../receivables/data/receivables_repository.dart';
import '../receivables/presentation/invoice_detail_screen.dart';
import '../receivables/presentation/invoices_screen.dart';

/// Landing screen of a bottom tab: the section's screens as round buttons in
/// the top half, and its recent records (money received, invoices, orders,
/// activity) in the bottom half.
///
/// The member only sees the screens they may use; without access to the
/// history's feature, the buttons fill the screen.
class SectionHubScreen extends ConsumerWidget {
  const SectionHubScreen({super.key, required this.section});

  final NavSection section;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final access = ref.watch(businessAccessProvider).value;
    if (access == null) return const LoadingView();
    final features = AppFeature.values.where((f) => f.section == section && access.canSee(f)).toList();
    final history = section.historyFeature;
    final showHistory = history != null && history.available && access.canSee(history);
    return Column(
      children: [
        Expanded(child: _ShortcutGrid(features: features)),
        if (showHistory) ...[
          const Divider(height: 1),
          Expanded(
            child: _HubHistory(section: section, feature: history),
          ),
        ],
      ],
    );
  }
}

class _ShortcutGrid extends StatelessWidget {
  const _ShortcutGrid({required this.features});

  final List<AppFeature> features;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, constraints) {
      final perRow = constraints.maxWidth >= 600 ? 5 : (constraints.maxWidth >= 360 ? 4 : 3);
      final width = (constraints.maxWidth - 16) / perRow;
      return SingleChildScrollView(
        padding: const EdgeInsets.fromLTRB(8, 16, 8, 8),
        child: Center(
          child: Wrap(
            runSpacing: 12,
            children: [
              for (final feature in features)
                SizedBox(
                  width: width,
                  child: _ShortcutButton(feature: feature),
                ),
            ],
          ),
        ),
      );
    },
  );
}

/// A screen of the section as a round icon with its name underneath.
class _ShortcutButton extends StatelessWidget {
  const _ShortcutButton({required this.feature});

  final AppFeature feature;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final label = feature.label(context.l10n);
    return InkWell(
      borderRadius: BorderRadius.circular(16),
      onTap: () => context.go(feature.path),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Ink(
              width: 60,
              height: 60,
              decoration: ShapeDecoration(
                shape: const CircleBorder(),
                color: feature.available ? scheme.primaryContainer : scheme.surfaceContainerHighest,
              ),
              child: Icon(
                feature.icon,
                size: 28,
                color: feature.available ? scheme.onPrimaryContainer : scheme.onSurfaceVariant,
              ),
            ),
            const SizedBox(height: 6),
            Text(
              label,
              style: theme.textTheme.labelMedium,
              textAlign: TextAlign.center,
              maxLines: 2,
              overflow: TextOverflow.ellipsis,
            ),
            if (!feature.available) ...[const SizedBox(height: 4), const FittedBox(child: FutureUpdateBadge())],
          ],
        ),
      ),
    );
  }
}

/// The section's latest records, newest first, with a link to the full screen.
class _HubHistory extends ConsumerStatefulWidget {
  const _HubHistory({required this.section, required this.feature});

  final NavSection section;
  final AppFeature feature;

  @override
  ConsumerState<_HubHistory> createState() => _HubHistoryState();
}

class _HubHistoryState extends ConsumerState<_HubHistory> {
  /// Bumped when coming back from a record, so the list loads again.
  int _generation = 0;

  Future<void> _open(Widget page) async {
    await pushPage<void>(context, page);
    if (mounted) setState(() => _generation++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final key = ValueKey(_generation);
    final (String title, Widget list) = switch (widget.section) {
      NavSection.payments => (
        l10n.hubHistoryPayments,
        PagedListView<PaymentItemView>(
          key: key,
          loader: (next) => ref.read(paymentsRepositoryProvider).payments(next),
          emptyMessage: l10n.paymentsEmpty,
          itemBuilder: (context, item) => PaymentTile(
            item: item,
            onTap: () => _open(PaymentDetailScreen(recordId: item.id!)),
          ),
        ),
      ),
      NavSection.receivables => (
        l10n.hubHistoryInvoices,
        PagedListView<InvoiceSummary>(
          key: key,
          loader: (next) => ref.read(receivablesRepositoryProvider).invoices(next),
          emptyMessage: l10n.invoicesEmpty,
          itemBuilder: (context, invoice) => InvoiceTile(
            invoice: invoice,
            onTap: () => _open(InvoiceDetailScreen(invoiceId: invoice.id!)),
          ),
        ),
      ),
      NavSection.sales => (
        l10n.hubHistoryOrders,
        PagedListView<OrderSummary>(
          key: key,
          loader: (next) => ref.read(orderRepositoryProvider).orders(next),
          emptyMessage: l10n.ordersEmpty,
          itemBuilder: (context, order) => OrderTile(
            order: order,
            onTap: () => _open(OrderDetailScreen(orderId: order.id!)),
          ),
        ),
      ),
      _ => (
        l10n.hubHistoryActivity,
        PagedListView<AuditEventView>(
          key: key,
          loader: (next) => ref.read(auditRepositoryProvider).events(next),
          emptyMessage: l10n.auditEmpty,
          itemBuilder: (context, event) => AuditEventTile(event: event),
        ),
      ),
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 4, 4, 0),
          child: Row(
            children: [
              Expanded(child: Text(title, style: theme.textTheme.titleSmall)),
              TextButton(onPressed: () => context.go(widget.feature.path), child: Text(l10n.hubSeeAll)),
            ],
          ),
        ),
        Expanded(child: list),
      ],
    );
  }
}
