import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/product_batch_view.dart';
import '../../../core/api/generated/models/product_summary.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/sync/connection_status.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/presentation/batches_screen.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/payment_form.dart';
import '../data/stock_repository.dart';

/// The batch typed or chosen for one line of a stock document.
class BatchDraft {
  final number = TextEditingController();
  final cost = TextEditingController();
  LocalDate? made;
  LocalDate? expiry;

  /// Problems by field, named as the backend names them.
  Map<String, String> errors = const {};

  void dispose() {
    number.dispose();
    cost.dispose();
  }

  /// The product's batch with the typed number (case does not matter).
  ProductBatchView? existingIn(List<ProductBatchView>? batches) {
    final typed = number.text.trim().toLowerCase();
    if (typed.isEmpty) return null;
    return batches?.where((b) => b.batchNumber?.toLowerCase() == typed).firstOrNull;
  }

  /// The batch to send, or null after marking what is wrong. [batches] are
  /// the product's batches, null while unknown: then the backend decides
  /// whether an expiry date was needed. When [offline] it would only say so
  /// after the goods are put away, so the date is asked for now (an existing
  /// batch accepts its own date).
  StockBatch? validate(
    AppLocalizations l10n, {
    required List<ProductBatchView>? batches,
    required bool adjusting,
    required bool seesCost,
    required bool offline,
  }) {
    final typed = number.text.trim();
    if (typed.isEmpty) {
      errors = {'batchNumber': adjusting ? l10n.stockBatchChooseRequired : l10n.stockBatchRequired};
      return null;
    }
    final existing = existingIn(batches);
    if (adjusting || existing != null) {
      errors = const {};
      return StockBatch(existing?.batchNumber ?? typed);
    }
    final made = this.made;
    final expiry = this.expiry;
    final costText = cost.text.trim();
    final paise = !seesCost || costText.isEmpty ? null : Money.tryParseRupees(costText);
    errors = {
      if (expiry == null && batches != null)
        'expiryDate': l10n.stockBatchExpiryRequired
      else if (expiry == null && offline)
        'expiryDate': l10n.stockBatchExpiryOffline,
      if (made != null && expiry != null && made.isAfter(expiry)) 'manufactureDate': l10n.batchMadeAfterExpiry,
      if (seesCost && costText.isNotEmpty && paise == null) 'buyingPrice': l10n.mdAmountInvalid,
    };
    return errors.isEmpty ? StockBatch(typed, manufactureDate: made, expiryDate: expiry, buyingPrice: paise) : null;
  }
}

/// The batch part of a stock line. Receiving: type a number or choose an
/// existing batch; a new one also takes its dates and buying price.
/// Adjusting: choose an existing batch.
class StockBatchFields extends ConsumerWidget {
  const StockBatchFields({
    super.key,
    required this.product,
    required this.draft,
    required this.godownId,
    required this.adjusting,
    required this.enabled,
    required this.onChanged,
  });

  final ProductSummary product;
  final BatchDraft draft;
  final String? godownId;
  final bool adjusting;
  final bool enabled;
  final VoidCallback onChanged;

  void _clearError(String field) => draft.errors = {...draft.errors}..remove(field);

  Future<void> _choose(BuildContext context) async {
    final chosen = await showBatchPicker(context, product: product, godownId: godownId);
    if (chosen == null) return;
    draft.number.text = chosen.batchNumber ?? '';
    draft.errors = const {};
    onChanged();
  }

  Future<void> _pickDate(BuildContext context, WidgetRef ref, {required bool expiry}) async {
    final picked = await pickBatchDate(
      context,
      today: LocalDate.fromDateTime(ref.read(clockProvider)().toLocal()),
      current: expiry ? draft.expiry : draft.made,
      expiry: expiry,
    );
    if (picked == null) return;
    expiry ? draft.expiry = picked : draft.made = picked;
    _clearError('expiryDate');
    _clearError('manufactureDate');
    onChanged();
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    if (adjusting) {
      final number = draft.number.text;
      return PickerField(
        label: l10n.batchNumber,
        text: number.isEmpty ? l10n.stockBatchChoose : number,
        error: draft.errors['batchNumber'],
        onTap: enabled ? () => _choose(context) : null,
      );
    }
    final batches = ref.watch(productBatchesProvider(product.id!)).value;
    final maybeKnown = batches == null && ref.watch(connectionStatusProvider);
    final existing = draft.existingIn(batches);
    final expires = LocalDate.tryParse(existing?.expiryDate);
    const gap = SizedBox(height: 12);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        TextField(
          controller: draft.number,
          enabled: enabled,
          maxLength: 64,
          autocorrect: false,
          decoration: InputDecoration(
            labelText: l10n.batchNumber,
            counterText: '',
            helperText: expires == null ? null : l10n.stockBatchExisting(expires.format(locale)),
            errorText: draft.errors['batchNumber'],
            errorMaxLines: 3,
            suffixIcon: batches == null || batches.isEmpty
                ? null
                : IconButton(
                    icon: const Icon(Icons.expand_more),
                    tooltip: l10n.stockBatchChoose,
                    onPressed: enabled ? () => _choose(context) : null,
                  ),
          ),
          onChanged: (_) {
            _clearError('batchNumber');
            onChanged(); // a known number hides the fields of a new batch
          },
        ),
        if (existing == null) ...[
          gap,
          PickerField(
            label: l10n.batchExpiryDate,
            text: draft.expiry?.format(locale) ?? (maybeKnown ? l10n.stockBatchExpiryIfNew : l10n.batchNoDate),
            error: draft.errors['expiryDate'],
            onTap: enabled ? () => _pickDate(context, ref, expiry: true) : null,
          ),
          gap,
          PickerField(
            label: l10n.batchManufactureDate,
            text: draft.made?.format(locale) ?? l10n.batchNoDate,
            error: draft.errors['manufactureDate'],
            onTap: enabled ? () => _pickDate(context, ref, expiry: false) : null,
            trailing: draft.made == null || !enabled
                ? null
                : GestureDetector(
                    onTap: () {
                      draft.made = null;
                      _clearError('manufactureDate');
                      onChanged();
                    },
                    child: Icon(Icons.clear, size: 18, semanticLabel: l10n.batchClearDate),
                  ),
          ),
          if (holds(ref, 'PRODUCT_COST_READ')) ...[
            gap,
            TextField(
              controller: draft.cost,
              enabled: enabled,
              keyboardType: const TextInputType.numberWithOptions(decimal: true),
              decoration: InputDecoration(
                labelText: l10n.productBuyingPricePer(product.baseUnit ?? ''),
                helperText: l10n.stockBatchCostHelp,
                helperMaxLines: 2,
                prefixText: '₹ ', // l10n-ignore
                errorText: draft.errors['buyingPrice'],
                errorMaxLines: 3,
              ),
              onChanged: (_) {
                if (draft.errors.containsKey('buyingPrice')) {
                  _clearError('buyingPrice');
                  onChanged();
                }
              },
            ),
          ],
        ],
      ],
    );
  }
}

/// Chooses one of the product's batches, soonest expiry first, showing what
/// [godownId] has of each to members who may see stock.
Future<ProductBatchView?> showBatchPicker(
  BuildContext context, {
  required ProductSummary product,
  required String? godownId,
}) => showModalBottomSheet<ProductBatchView>(
  context: context,
  showDragHandle: true,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (_) => _BatchPicker(product: product, godownId: godownId),
);

class _BatchPicker extends ConsumerWidget {
  const _BatchPicker({required this.product, required this.godownId});

  final ProductSummary product;
  final String? godownId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final id = product.id!;
    final godown = godownId;
    final stock = godown != null && holds(ref, 'STOCK_READ')
        ? ref.watch(batchStockProvider((godownId: godown, productId: id))).value
        : null;
    final today = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.6,
      child: Column(
        children: [
          ListTile(
            title: Text(l10n.stockBatchChoose, style: Theme.of(context).textTheme.titleLarge),
            subtitle: Text(product.name ?? product.sku ?? ''),
          ),
          Expanded(
            child: switch (ref.watch(productBatchesProvider(id))) {
              AsyncData(:final value) when value.isEmpty => EmptyView(
                message: l10n.batchesEmpty,
                icon: Icons.layers_outlined,
              ),
              AsyncData(:final value) => ListView(
                children: [
                  for (final batch in value)
                    ListTile(
                      title: Text(batch.batchNumber ?? ''),
                      subtitle: Text(
                        [
                          if (LocalDate.tryParse(batch.expiryDate) case final expiry?)
                            l10n.batchExpiresOn(expiry.format(locale)),
                          if (stock != null)
                            Quantity.formatWithUnit(
                              stock[batch.id] ?? Decimal.zero,
                              product.baseUnit ?? '',
                              locale: locale,
                            ),
                        ].join(' · '),
                      ),
                      trailing: LocalDate.tryParse(batch.expiryDate)?.isBefore(today) ?? false
                          ? StatusChip(label: l10n.batchExpired, tone: StatusTone.danger)
                          : null,
                      onTap: () => Navigator.of(context).pop(batch),
                    ),
                ],
              ),
              AsyncError(:final error) => ErrorView(
                error: error,
                onRetry: () => ref.invalidate(productBatchesProvider(id)),
              ),
              _ => const LoadingView(),
            },
          ),
        ],
      ),
    );
  }
}
