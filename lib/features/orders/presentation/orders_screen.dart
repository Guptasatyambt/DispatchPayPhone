import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/order_summary.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/order_repository.dart';
import 'order_detail_screen.dart';
import 'order_editor_screen.dart';
import 'order_texts.dart';
import 'sales_summary.dart';

/// Sales orders, newest first, with a search by order number and a filter
/// by status. A worker sees the orders of their godowns only.
class OrdersScreen extends ConsumerStatefulWidget {
  const OrdersScreen({super.key});

  @override
  ConsumerState<OrdersScreen> createState() => _OrdersScreenState();
}

/// The status filters: open orders (still to deliver) first.
enum _Filter { open, draft, fulfilled, cancelled, all }

class _OrdersScreenState extends ConsumerState<OrdersScreen> {
  String _query = '';
  _Filter _filter = _Filter.open;

  /// Bumped when coming back from an order, so the list loads again.
  int _generation = 0;

  /// Keeps the search field (and its keyboard) while the list reloads.
  final _searchKey = GlobalKey();

  List<String>? get _statuses => switch (_filter) {
    _Filter.open => const [OrderStatus.confirmed, OrderStatus.partiallyDispatched],
    _Filter.draft => const [OrderStatus.draft],
    _Filter.fulfilled => const [OrderStatus.fulfilled],
    _Filter.cancelled => const [OrderStatus.cancelled],
    _Filter.all => null,
  };

  String _label(AppLocalizations l10n, _Filter filter) => switch (filter) {
    _Filter.open => l10n.ordersFilterOpen,
    _Filter.draft => l10n.ordersFilterDrafts,
    _Filter.fulfilled => l10n.orderStatusFulfilled,
    _Filter.cancelled => l10n.orderStatusCancelled,
    _Filter.all => l10n.stockAllTypes,
  };

  Future<void> _open(String id) async {
    await pushPage<void>(context, OrderDetailScreen(orderId: id));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _create() async {
    final created = await pushPage<String>(context, const OrderEditorScreen());
    if (created != null && mounted) {
      setState(() => _filter = _Filter.draft);
      await _open(created);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(orderRepositoryProvider);
    final statuses = _statuses;
    final query = _query;
    return DesignScaffold(
      body: PagedListView<OrderSummary>(
        key: ValueKey((statuses, query, _generation)),
        loader: (next) => repository.orders(next, statuses: statuses, query: query),
        emptyMessage: l10n.ordersEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: AppFeature.orders.label(l10n),
          subtitle: l10n.ordersListSubtitle,
          summary: salesSummaryCards(context, ref, SalesCards.orders),
          search: DesignSearchField(
            key: _searchKey,
            hint: l10n.ordersSearchHint,
            initial: query,
            onChanged: (q) => setState(() => _query = q),
          ),
          filters: FilterBar(
            pills: FilterPills<_Filter>(
              options: [
                for (final filter in _Filter.values)
                  (value: filter, label: _label(l10n, filter), accent: _accent(filter), icon: null),
              ],
              selected: _filter,
              onSelected: (f) => setState(() => _filter = f),
            ),
          ),
        ),
        itemBuilder: (context, order) => OrderTile(order: order, onTap: () => _open(order.id!)),
      ),
      floatingActionButton: holds(ref, 'ORDER_CREATE')
          ? FloatingActionButton.extended(onPressed: _create, icon: const Icon(Icons.add), label: Text(l10n.orderNew))
          : null,
    );
  }

  BrandAccent _accent(_Filter filter) => switch (filter) {
    _Filter.open => BrandAccent.purple,
    _Filter.draft => BrandAccent.orange,
    _Filter.fulfilled => BrandAccent.blue,
    _Filter.cancelled => BrandAccent.red,
    _Filter.all => BrandAccent.navy,
  };
}

/// One order in the list: customer, number, godown, date, total and status.
class OrderTile extends StatelessWidget {
  const OrderTile({super.key, required this.order, this.onTap});

  final OrderSummary order;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final requested = LocalDate.tryParse(order.requestedDate);
    final total = order.total;
    final status = order.status?.json;
    final (accent, icon) = orderStyle(status);
    return DashboardRow(
      icon: icon,
      accent: accent,
      title: order.customer?.name ?? '',
      subtitle: [
        orderTitle(l10n, order.number),
        ?order.godownName,
        if (requested != null) requested.format(locale),
      ].join(' · '),
      badge: Wrap(
        spacing: 4,
        runSpacing: 4,
        crossAxisAlignment: WrapCrossAlignment.center,
        children: [
          StatusChip(label: orderStatusLabel(l10n, status), tone: orderStatusTone(status)),
          PendingSyncChip(recordId: order.id),
        ],
      ),
      trailing: total == null ? null : RowAmount(total),
      onTap: onTap,
    );
  }
}
