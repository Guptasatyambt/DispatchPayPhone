import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/batch_balance_view.dart';
import '../../../core/api/generated/models/product_summary.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/presentation/common.dart';
import '../data/stock_repository.dart';
import 'movements_screen.dart';
import 'stock_screen.dart';

/// Stock of each batch per godown, soonest expiry first within a product.
/// Starts with the filters of the stock screen; a batch opens its history.
class BatchBalancesScreen extends ConsumerStatefulWidget {
  const BatchBalancesScreen({super.key, this.godownId, this.product});

  final String? godownId;
  final ProductSummary? product;

  @override
  ConsumerState<BatchBalancesScreen> createState() => _BatchBalancesScreenState();
}

class _BatchBalancesScreenState extends ConsumerState<BatchBalancesScreen> {
  late String? _godownId = widget.godownId;

  /// Batches are never deleted, so used-up ones are hidden to begin with.
  bool _hideEmpty = true;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final repository = ref.read(stockRepositoryProvider);
    final today = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
    final godownId = _godownId;
    final hideEmpty = _hideEmpty;
    final product = widget.product;
    return DesignScaffold(
      title: product == null ? l10n.stockByBatch : '${l10n.stockByBatch} · ${product.name ?? product.sku ?? ''}',
      body: PagedListView<BatchBalanceView>(
        key: ValueKey((godownId, hideEmpty)),
        loader: (next) =>
            repository.batchBalances(next, godownId: godownId, productId: product?.id, nonZero: hideEmpty),
        emptyMessage: l10n.stockByBatchEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          filters: FilterBar(
            pills: Align(
              alignment: AlignmentDirectional.centerStart,
              child: AccentFilterPill(
                label: l10n.stockHideEmpty,
                icon: Icons.filter_alt_outlined,
                selected: hideEmpty,
                onTap: () => setState(() => _hideEmpty = !hideEmpty),
              ),
            ),
            menus: [
              GodownFilter(
                godowns: ref.watch(allGodownsProvider).value,
                value: godownId,
                onChanged: (id) => setState(() => _godownId = id),
              ),
            ],
          ),
        ),
        itemBuilder: (context, balance) {
          final batch = balance.batch;
          final number = batch?.batchNumber ?? '';
          final expiry = LocalDate.tryParse(batch?.expiryDate);
          final expired = expiry != null && expiry.isBefore(today);
          final quantity = balance.quantity.toDecimalOrNull();
          final name = balance.productName ?? balance.sku ?? '';
          return DashboardRow(
            icon: Icons.layers,
            accent: expired ? BrandAccent.red : BrandAccent.green,
            title: name,
            subtitle: [
              l10n.stockBatchShown(number),
              if (expiry != null) l10n.batchExpiresOn(expiry.format(locale)),
              if (godownId == null) ?balance.godownName,
            ].join(' · '),
            badge: expired ? StatusChip(label: l10n.batchExpired, tone: StatusTone.danger) : null,
            trailing: quantity == null ? null : QuantityText(quantity, balance.baseUnit ?? ''),
            onTap: () => pushPage<void>(
              context,
              MovementsScreen(
                godownId: balance.godownId,
                productId: balance.productId,
                productLabel: '$name · ${l10n.stockBatchShown(number)}',
                batchId: batch?.id,
              ),
            ),
          );
        },
      ),
    );
  }
}
