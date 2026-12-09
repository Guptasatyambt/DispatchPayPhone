import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/generated/models/movement_view.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../master_data/data/master_data_repository.dart';
import '../data/stock_repository.dart';
import 'stock_screen.dart';
import 'stock_texts.dart';

/// The stock ledger, newest first: every movement in and out, with the
/// balance it left. Opened for one product in one godown from a balance, or
/// for everything from the stock screen, with filters by godown and kind.
class MovementsScreen extends ConsumerStatefulWidget {
  const MovementsScreen({super.key, this.godownId, this.productId, this.productLabel});

  final String? godownId;

  /// Set when opened from a balance: the history of that product only.
  final String? productId;
  final String? productLabel;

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

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: Column(
        children: [
          if (!_forProduct)
            Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
              child: GodownFilter(godowns: godowns, value: godownId, onChanged: (id) => setState(() => _godownId = id)),
            ),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
            child: Row(
              children: [
                for (final option in [null, ...MovementType.all])
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(option == null ? l10n.stockAllTypes : movementTypeLabel(l10n, option)),
                      selected: type == option,
                      onSelected: (_) => setState(() => _type = option),
                    ),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: PagedListView<MovementView>(
              key: ValueKey((godownId, type)),
              loader: (next) => repository.movements(next, godownId: godownId, productId: widget.productId, type: type),
              emptyMessage: l10n.stockHistoryEmpty,
              itemBuilder: (context, movement) => MovementTile(
                movement: movement,
                showProduct: !_forProduct,
                godownName: godownId == null ? godownNames[movement.godownId] : null,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

/// One movement: what happened, when, why, how much and the balance after.
class MovementTile extends StatelessWidget {
  const MovementTile({super.key, required this.movement, required this.showProduct, this.godownName});

  final MovementView movement;
  final bool showProduct;
  final String? godownName;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final type = movement.type?.json;
    final quantity = movement.quantity.toDecimalOrNull() ?? Decimal.zero;
    final balance = movement.balanceAfter.toDecimalOrNull();
    final unit = movement.baseUnit ?? '';
    final entered = movement.enteredQuantity.toDecimalOrNull();
    final enteredUnit = movement.enteredUnit;
    final posted = movement.postedAt;
    final colour = quantity.sign < 0 ? theme.colorScheme.error : Colors.green.shade700;
    final sign = quantity.sign > 0 ? '+' : '';

    final details = [
      if (posted != null) DateFormat.yMMMd(locale).add_jm().format(posted.toLocal()),
      ?godownName,
      if (movement.reason != null) adjustmentReasonLabel(l10n, movement.reason),
      if (movement.reference != null) l10n.stockReferenceShown(movement.reference!),
      if (entered != null && enteredUnit != null && enteredUnit != unit)
        l10n.stockEntered(Quantity.formatWithUnit(entered.abs(), enteredUnit, locale: locale)),
    ];

    return ListTile(
      leading: CircleAvatar(
        backgroundColor: colour.withValues(alpha: 0.12),
        foregroundColor: colour,
        child: Icon(movementTypeIcon(type)),
      ),
      title: Text(
        showProduct ? '${movement.sku ?? ''} · ${movementTypeLabel(l10n, type)}' : movementTypeLabel(l10n, type),
      ),
      subtitle: Text([details.join(' · '), ?movement.note].join('\n')),
      isThreeLine: movement.note != null,
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Text(
            '$sign${Quantity.formatWithUnit(quantity, unit, locale: locale)}',
            style: theme.textTheme.titleSmall?.copyWith(
              color: colour,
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
    );
  }
}
