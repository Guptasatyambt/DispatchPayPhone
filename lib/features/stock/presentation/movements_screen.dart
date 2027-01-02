import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/generated/models/movement_view.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../master_data/data/master_data_repository.dart';
import '../data/stock_repository.dart';
import 'stock_screen.dart';
import 'stock_texts.dart';

/// The stock ledger, newest first: every movement in and out, with the
/// balance it left. Opened for one product in one godown from a balance, or
/// for everything from the stock screen, with filters by godown and kind.
class MovementsScreen extends ConsumerStatefulWidget {
  const MovementsScreen({super.key, this.godownId, this.productId, this.productLabel, this.batchId});

  final String? godownId;

  /// Set when opened from a balance: the history of that product only.
  final String? productId;
  final String? productLabel;

  /// Set when opened from a batch: its movements only.
  final String? batchId;

  @override
  ConsumerState<MovementsScreen> createState() => _MovementsScreenState();
}

class _MovementsScreenState extends ConsumerState<MovementsScreen> {
  late String? _godownId = widget.godownId;
  String? _type;

  bool get _forProduct => widget.productId != null;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(stockRepositoryProvider);
    final godowns = ref.watch(allGodownsProvider).value;
    final godownNames = {for (final g in godowns ?? const <GodownView>[]) g.id: g.name};
    final godownId = _godownId;
    final type = _type;
    final title = _forProduct
        ? [widget.productLabel ?? '', if (godownId != null) ?godownNames[godownId]].join(' · ')
        : l10n.stockHistory;

    return DesignScaffold(
      title: title,
      body: PagedListView<MovementView>(
        key: ValueKey((godownId, type)),
        loader: (next) => repository.movements(
          next,
          godownId: godownId,
          productId: widget.productId,
          batchId: widget.batchId,
          type: type,
        ),
        emptyMessage: l10n.stockHistoryEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          filters: FilterBar(
            pills: FilterPills<String?>(
              options: [
                (value: null, label: l10n.stockAllTypes, accent: BrandAccent.navy, icon: Icons.apps),
                for (final option in MovementType.all)
                  (
                    value: option,
                    label: movementTypeLabel(l10n, option),
                    accent: BrandAccent.blue,
                    icon: movementTypeIcon(option),
                  ),
              ],
              selected: type,
              onSelected: (t) => setState(() => _type = t),
            ),
            menus: [
              if (!_forProduct)
                GodownFilter(godowns: godowns, value: godownId, onChanged: (id) => setState(() => _godownId = id)),
            ],
          ),
        ),
        itemBuilder: (context, movement) => MovementTile(
          movement: movement,
          showProduct: !_forProduct,
          forBatch: widget.batchId != null,
          godownName: godownId == null ? godownNames[movement.godownId] : null,
        ),
      ),
    );
  }
}

/// One movement: what happened, when, why, how much and the balance after.
class MovementTile extends StatelessWidget {
  const MovementTile({
    super.key,
    required this.movement,
    required this.showProduct,
    this.godownName,
    this.forBatch = false,
  });

  final MovementView movement;
  final bool showProduct;

  /// In a batch's own history: its balance, not the product's.
  final bool forBatch;
  final String? godownName;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final type = movement.type?.json;
    final quantity = movement.quantity.toDecimalOrNull() ?? Decimal.zero;
    final balance = (forBatch ? movement.batchBalanceAfter : movement.balanceAfter).toDecimalOrNull();
    final unit = movement.baseUnit ?? '';
    final entered = movement.enteredQuantity.toDecimalOrNull();
    final enteredUnit = movement.enteredUnit;
    final posted = movement.postedAt;
    final accent = quantity.sign < 0 ? BrandAccent.red : BrandAccent.green;
    final colour = accent.of(context);
    final sign = quantity.sign > 0 ? '+' : '';

    final details = [
      if (posted != null) DateFormat.yMMMd(locale).add_jm().format(posted.toLocal()),
      ?godownName,
      if (!forBatch)
        if (movement.batch?.batchNumber case final number?) l10n.stockBatchShown(number),
      if (movement.reason != null) adjustmentReasonLabel(l10n, movement.reason),
      if (movement.reference != null) l10n.stockReferenceShown(movement.reference!),
      if (entered != null && enteredUnit != null && enteredUnit != unit)
        l10n.stockEntered(Quantity.formatWithUnit(entered.abs(), enteredUnit, locale: locale)),
    ];

    final note = movement.note;
    return DashboardRow(
      icon: movementTypeIcon(type),
      accent: accent,
      title: showProduct ? '${movement.sku ?? ''} · ${movementTypeLabel(l10n, type)}' : movementTypeLabel(l10n, type),
      subtitle: details.join(' · '),
      badge: note == null
          ? null
          : Text(note, style: theme.textTheme.bodySmall, maxLines: 2, overflow: TextOverflow.ellipsis),
      trailing: Padding(
        padding: const EdgeInsets.only(right: 8),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Text(
              '$sign${Quantity.formatWithUnit(quantity, unit, locale: locale)}',
              style: theme.textTheme.titleSmall?.copyWith(
                color: colour,
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
            ),
            if (balance != null)
              Text(
                l10n.stockBalanceAfter(Quantity.formatWithUnit(balance, unit, locale: locale)),
                style: theme.textTheme.bodySmall,
              ),
          ],
        ),
      ),
    );
  }
}
