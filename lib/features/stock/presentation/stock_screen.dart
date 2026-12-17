import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/balance_view.dart';
import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/generated/models/product_summary.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/data/units.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/products_screen.dart';
import '../data/stock_repository.dart';
import 'movements_screen.dart';
import 'stock_document_screen.dart';

/// Stock on hand per godown and product, with filters, the movement history
/// and the actions that change stock by hand: receiving, opening stock and
/// adjusting. What shows depends on the member's stock permissions.
class StockScreen extends ConsumerStatefulWidget {
  const StockScreen({super.key});

  @override
  ConsumerState<StockScreen> createState() => _StockScreenState();
}

class _StockScreenState extends ConsumerState<StockScreen> {
  String? _godownId;
  ProductSummary? _product;
  bool _hideEmpty = false;

  /// Bumped after a posting, so the balances load again.
  int _generation = 0;

  Future<void> _pickProduct() async {
    final product = await showProductPicker(context, includeInactive: true);
    if (product != null && mounted) setState(() => _product = product);
  }

  Future<void> _post(StockDocumentKind kind) async {
    final posted = await pushPage<bool>(context, StockDocumentScreen(kind: kind, godownId: _godownId));
    if (posted ?? false) setState(() => _generation++);
  }

  Future<void> _chooseAction(bool canInward, bool canAdjust) async {
    final l10n = context.l10n;
    final kind = await showModalBottomSheet<StockDocumentKind>(
      context: context,
      showDragHandle: true,
      builder: (context) => SafeArea(
        child: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              if (canInward) ...[
                ListTile(
                  leading: const Icon(Icons.move_to_inbox_outlined),
                  title: Text(l10n.stockInwardTitle),
                  subtitle: Text(l10n.stockInwardHelp),
                  onTap: () => Navigator.of(context).pop(StockDocumentKind.inward),
                ),
                ListTile(
                  leading: const Icon(Icons.flag_outlined),
                  title: Text(l10n.stockOpeningTitle),
                  subtitle: Text(l10n.stockOpeningHelp),
                  onTap: () => Navigator.of(context).pop(StockDocumentKind.opening),
                ),
              ],
              if (canAdjust)
                ListTile(
                  leading: const Icon(Icons.tune),
                  title: Text(l10n.stockAdjustTitle),
                  subtitle: Text(l10n.stockAdjustHelp),
                  onTap: () => Navigator.of(context).pop(StockDocumentKind.adjustment),
                ),
            ],
          ),
        ),
      ),
    );
    if (kind != null && mounted) await _post(kind);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canRead = holds(ref, 'STOCK_READ');
    final canInward = holds(ref, 'STOCK_INWARD');
    final canAdjust = holds(ref, 'STOCK_ADJUST');
    final godowns = ref.watch(allGodownsProvider);
    final repository = ref.read(stockRepositoryProvider);

    final fab = canInward || canAdjust
        ? FloatingActionButton.extended(
            onPressed: () => _chooseAction(canInward, canAdjust),
            icon: const Icon(Icons.edit_note),
            label: Text(l10n.stockChange),
          )
        : null;

    if (!canRead) {
      return Scaffold(
        body: EmptyView(message: l10n.stockNoRead, icon: Icons.inventory_2_outlined),
        floatingActionButton: fab,
      );
    }

    final godownId = _godownId;
    final productId = _product?.id;
    final hideEmpty = _hideEmpty;
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
            child: Row(
              children: [
                Expanded(
                  child: GodownFilter(godowns: godowns.value, value: godownId, onChanged: _setGodown),
                ),
                const SizedBox(width: 8),
                IconButton.outlined(
                  icon: const Icon(Icons.history),
                  tooltip: l10n.stockHistory,
                  onPressed: () => pushPage<void>(context, MovementsScreen(godownId: godownId)),
                ),
              ],
            ),
          ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                InputChip(
                  avatar: const Icon(Icons.search, size: 18),
                  label: Text(_product == null ? l10n.stockAnyProduct : _product!.name ?? _product!.sku ?? ''),
                  selected: _product != null,
                  onPressed: _pickProduct,
                  onDeleted: _product == null ? null : () => setState(() => _product = null),
                ),
                const SizedBox(width: 8),
                FilterChip(
                  label: Text(l10n.stockHideEmpty),
                  selected: hideEmpty,
                  onSelected: (value) => setState(() => _hideEmpty = value),
                ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: PagedListView<BalanceView>(
              key: ValueKey((godownId, productId, hideEmpty, _generation)),
              loader: (next) => repository.balances(next, godownId: godownId, productId: productId, nonZero: hideEmpty),
              emptyMessage: l10n.stockEmpty,
              itemBuilder: (context, balance) => BalanceTile(
                balance: balance,
                showGodown: godownId == null,
                onTap: () => pushPage<void>(
                  context,
                  MovementsScreen(
                    godownId: balance.godownId,
                    productId: balance.productId,
                    productLabel: balance.productName ?? balance.sku,
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
      floatingActionButton: fab,
    );
  }

  void _setGodown(String? id) => setState(() => _godownId = id);
}

/// Godown dropdown with "All godowns" first.
class GodownFilter extends StatelessWidget {
  const GodownFilter({super.key, required this.godowns, required this.value, required this.onChanged});

  final List<GodownView>? godowns;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final list = godowns ?? const <GodownView>[];
    return DropdownButtonFormField<String?>(
      initialValue: list.any((g) => g.id == value) ? value : null,
      isExpanded: true,
      decoration: InputDecoration(labelText: l10n.stockGodown, isDense: true, border: const OutlineInputBorder()),
      items: [
        DropdownMenuItem(child: Text(l10n.stockAllGodowns)),
        for (final g in list) DropdownMenuItem(value: g.id, child: Text(g.name ?? '')),
      ],
      onChanged: onChanged,
    );
  }
}

/// One product's stock in one godown.
class BalanceTile extends StatelessWidget {
  const BalanceTile({super.key, required this.balance, required this.showGodown, this.onTap});

  final BalanceView balance;
  final bool showGodown;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final quantity = balance.quantity.toDecimalOrNull();
    final inactive = balance.productStatus == productInactive;
    return ListTile(
      title: Text(balance.productName ?? balance.sku ?? ''),
      subtitle: Text(
        [?balance.sku, if (showGodown) ?balance.godownName, if (inactive) l10n.productStatusInactive].join(' · '),
      ),
      trailing: quantity == null
          ? null
          : QuantityText(
              quantity,
              balance.baseUnit ?? '',
              style: theme.textTheme.titleMedium?.copyWith(
                color: quantity.sign == 0 ? theme.colorScheme.outline : null,
              ),
            ),
      onTap: onTap,
    );
  }
}
