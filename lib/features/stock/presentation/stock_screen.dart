import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/balance_view.dart';
import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/generated/models/product_summary.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/data/units.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/master_summary.dart';
import '../../master_data/presentation/products_screen.dart';
import '../data/stock_repository.dart';
import 'batch_balances_screen.dart';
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
    final product = _product;
    final productId = product?.id;
    final hideEmpty = _hideEmpty;
    return DesignScaffold(
      body: PagedListView<BalanceView>(
        key: ValueKey((godownId, productId, hideEmpty, _generation)),
        loader: (next) => repository.balances(next, godownId: godownId, productId: productId, nonZero: hideEmpty),
        emptyMessage: l10n.stockEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: AppFeature.stock.label(l10n),
          subtitle: l10n.stockListSubtitle,
          showPeriod: false,
          summary: masterSummaryCards(context, ref, MasterCards.stock),
          actions: ActionTiles(
            actions: [
              DashboardAction(
                icon: Icons.history,
                label: l10n.stockHistory,
                accent: BrandAccent.navy,
                onTap: () => pushPage<void>(context, MovementsScreen(godownId: godownId)),
              ),
              DashboardAction(
                icon: Icons.layers,
                label: l10n.stockByBatch,
                accent: BrandAccent.purple,
                onTap: () => pushPage<void>(context, BatchBalancesScreen(godownId: godownId, product: product)),
              ),
              if (canInward) ...[
                DashboardAction(
                  icon: Icons.move_to_inbox,
                  label: l10n.stockInwardTitle,
                  accent: BrandAccent.green,
                  onTap: () => _post(StockDocumentKind.inward),
                ),
                DashboardAction(
                  icon: Icons.flag,
                  label: l10n.stockOpeningTitle,
                  accent: BrandAccent.blue,
                  onTap: () => _post(StockDocumentKind.opening),
                ),
              ],
              if (canAdjust)
                DashboardAction(
                  icon: Icons.tune,
                  label: l10n.stockAdjustTitle,
                  accent: BrandAccent.orange,
                  onTap: () => _post(StockDocumentKind.adjustment),
                ),
            ],
          ),
          filters: FilterBar(
            pills: SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              clipBehavior: Clip.none,
              child: Row(
                children: [
                  InputChip(
                    avatar: const Icon(Icons.search, size: 18),
                    label: Text(product == null ? l10n.stockAnyProduct : product.name ?? product.sku ?? ''),
                    selected: product != null,
                    showCheckmark: false,
                    onPressed: _pickProduct,
                    onDeleted: product == null ? null : () => setState(() => _product = null),
                  ),
                  const SizedBox(width: 8),
                  AccentFilterPill(
                    label: l10n.stockHideEmpty,
                    icon: Icons.filter_alt_outlined,
                    selected: hideEmpty,
                    onTap: () => setState(() => _hideEmpty = !hideEmpty),
                  ),
                ],
              ),
            ),
            menus: [GodownFilter(godowns: godowns.value, value: godownId, onChanged: _setGodown)],
          ),
        ),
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
      floatingActionButton: fab,
    );
  }

  void _setGodown(String? id) => setState(() => _godownId = id);
}

/// Godown menu chip with "All godowns" first.
class GodownFilter extends StatelessWidget {
  const GodownFilter({super.key, required this.godowns, required this.value, required this.onChanged});

  final List<GodownView>? godowns;
  final String? value;
  final ValueChanged<String?> onChanged;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final list = godowns ?? const <GodownView>[];
    final names = {for (final g in list) g.id: g.name ?? ''};
    return FilterMenuChip<String>(
      label: l10n.stockAllGodowns,
      icon: Icons.warehouse_outlined,
      options: [null, for (final g in list) ?g.id],
      optionLabel: (id) => id == null ? l10n.stockAllGodowns : names[id] ?? '',
      selected: names.containsKey(value) ? value : null,
      onSelected: onChanged,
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
    final empty = quantity == null || quantity.sign <= 0;
    return DashboardRow(
      icon: Icons.inventory_2,
      accent: inactive ? BrandAccent.navy : (empty ? BrandAccent.red : BrandAccent.green),
      title: balance.productName ?? balance.sku ?? '',
      subtitle: [
        ?balance.sku,
        if (showGodown) ?balance.godownName,
        if (inactive) l10n.productStatusInactive,
      ].join(' · '),
      trailing: quantity == null
          ? null
          : QuantityText(
              quantity,
              balance.baseUnit ?? '',
              style: theme.textTheme.titleSmall?.copyWith(
                fontWeight: FontWeight.w700,
                color: quantity.sign == 0 ? theme.colorScheme.outline : null,
              ),
            ),
      onTap: onTap,
    );
  }
}
