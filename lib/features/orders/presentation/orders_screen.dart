import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/order_summary.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/order_repository.dart';
import 'order_detail_screen.dart';
import 'order_editor_screen.dart';
import 'order_texts.dart';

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
    return Scaffold(
      body: Column(
        children: [
          SearchBox(hint: l10n.ordersSearchHint, onChanged: (q) => setState(() => _query = q)),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                for (final filter in _Filter.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_label(l10n, filter)),
                      selected: _filter == filter,
                      onSelected: (_) => setState(() => _filter = filter),
                    ),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: PagedListView<OrderSummary>(
              key: ValueKey((statuses, query, _generation)),
              loader: (next) => repository.orders(next, statuses: statuses, query: query),
              emptyMessage: l10n.ordersEmpty,
              itemBuilder: (context, order) => OrderTile(order: order, onTap: () => _open(order.id!)),
            ),
          ),
        ],
      ),
      floatingActionButton: holds(ref, 'ORDER_CREATE')
          ? FloatingActionButton.extended(onPressed: _create, icon: const Icon(Icons.add), label: Text(l10n.orderNew))
          : null,
    );
  }
}

/// One order in the list: number, customer, godown, dates, total and status.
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
    return ListTile(
      onTap: onTap,
      title: Text(order.customer?.name ?? ''),
      subtitle: PendingSyncSubtitle(
        recordId: order.id,
        text: [
          orderTitle(l10n, order.number),
          ?order.godownName,
          if (requested != null) requested.format(locale),
        ].join(' · '),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (total != null) MoneyText(total, style: Theme.of(context).textTheme.titleSmall),
          StatusChip(label: orderStatusLabel(l10n, status), tone: orderStatusTone(status)),
        ],
      ),
    );
  }
}
