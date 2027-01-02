import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/dispatch_expiry_warning.dart';
import '../../../core/api/generated/models/dispatch_line_view.dart';
import '../../../core/api/generated/models/line_batch_view.dart';
import '../../../core/api/generated/models/product_batch_view.dart';
import '../../../core/api/generated/models/return_line_batch_view.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/design.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../stock/data/stock_repository.dart';
import '../data/dispatch_repository.dart';

// Batches on dispatches and returns: what each line takes or gives back, the
// expiry warnings, and choosing the batches of a draft's line.

/// An expiry warning in words, e.g. "Expires in 5 days".
String expiryWarningText(AppLocalizations l10n, DispatchExpiryWarning warning) =>
    warning.code == 'BATCH_EXPIRED' || (warning.daysToExpiry ?? 0) < 0
    ? l10n.batchExpired
    : l10n.batchExpiresIn(warning.daysToExpiry ?? 0);

/// One batch under a product line: number, quantity, expiry, and in the
/// error colour why it needs a look.
class BatchLine extends StatelessWidget {
  const BatchLine({
    super.key,
    required this.number,
    required this.quantity,
    required this.unit,
    this.expiry,
    this.extra,
    this.warning,
  });

  final String? number;
  final String? quantity;
  final String? unit;
  final String? expiry;
  final String? extra;
  final String? warning;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final theme = Theme.of(context);
    final date = LocalDate.tryParse(expiry);
    return Text.rich(
      TextSpan(
        children: [
          TextSpan(
            text: [
              '${l10n.stockBatchShown(number ?? '')}: '
                  '${Quantity.formatWithUnit(quantity.toDecimalOrNull() ?? Decimal.zero, unit ?? '', locale: locale)}',
              if (date != null) l10n.batchExpiresOn(date.format(locale)),
              ?extra,
            ].join(' · '),
          ),
          if (warning != null)
            TextSpan(
              text: ' · $warning', // l10n-ignore
              style: TextStyle(color: theme.colorScheme.error, fontWeight: FontWeight.w600),
            ),
        ],
      ),
      style: theme.textTheme.bodySmall,
    );
  }
}

/// The batches of a dispatch line with their warnings. On a draft whose
/// batches were not chosen, those confirmation would take now.
class DispatchLineBatches extends StatelessWidget {
  const DispatchLineBatches({super.key, required this.line, required this.warnings});

  final DispatchLineView line;

  /// Every warning of the dispatch.
  final List<DispatchExpiryWarning>? warnings;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final batches = line.batches ?? const <LineBatchView>[];
    if (batches.isEmpty) return const SizedBox.shrink();
    Decimal of(String? wire) => wire.toDecimalOrNull() ?? Decimal.zero;
    String qty(Decimal value) => Quantity.formatWithUnit(value, line.baseUnit ?? '', locale: locale);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final b in batches)
          BatchLine(
            number: b.batchNumber,
            quantity: b.baseQuantity,
            unit: line.baseUnit,
            expiry: b.expiryDate,
            extra: of(b.reversedQuantity) + of(b.returnedQuantity) == Decimal.zero
                ? null
                : l10n.dispatchLineProgress(
                    qty(of(b.reversedQuantity)),
                    qty(of(b.returnedQuantity)),
                    qty(of(b.baseQuantity) - of(b.reversedQuantity) - of(b.returnedQuantity)),
                  ),
            warning: switch (warnings?.where((w) => w.line == line.line && w.batchId == b.batchId).firstOrNull) {
              final w? => expiryWarningText(l10n, w),
              null => null,
            },
          ),
      ],
    );
  }
}

/// The batches returned goods came from, and how much went back into each.
class ReturnLineBatches extends ConsumerWidget {
  const ReturnLineBatches({super.key, required this.batches, required this.unit, required this.inspected});

  final List<ReturnLineBatchView>? batches;
  final String? unit;
  final bool inspected;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final today = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final b in batches ?? const <ReturnLineBatchView>[])
          BatchLine(
            number: b.batchNumber,
            quantity: b.baseQuantity,
            unit: unit,
            expiry: b.expiryDate,
            extra: inspected
                ? l10n.returnBatchRestocked(
                    Quantity.formatWithUnit(
                      b.restockedQuantity.toDecimalOrNull() ?? Decimal.zero,
                      unit ?? '',
                      locale: locale,
                    ),
                  )
                : null,
            // Before inspection: a reason not to put it back into stock.
            warning: !inspected && (LocalDate.tryParse(b.expiryDate)?.isBefore(today) ?? false)
                ? l10n.batchExpired
                : null,
          ),
      ],
    );
  }
}

/// Chooses the batches a dispatch line takes its [quantity] from, in the
/// line's unit. Pops the picks, an empty list to leave it to confirmation
/// (soonest expiry first), or null when closed.
class BatchPickScreen extends ConsumerStatefulWidget {
  const BatchPickScreen({
    super.key,
    required this.productId,
    required this.productName,
    required this.godownId,
    required this.quantity,
    required this.unit,
    required this.baseUnit,
    required this.unitFactor,
    required this.picks,
  });

  final String productId;
  final String productName;
  final String godownId;
  final Decimal quantity;
  final String unit;
  final String baseUnit;

  /// Base units in one [unit]; null when not known.
  final Decimal? unitFactor;
  final List<BatchPick> picks;

  @override
  ConsumerState<BatchPickScreen> createState() => _BatchPickScreenState();
}

class _BatchPickScreenState extends ConsumerState<BatchPickScreen> {
  /// What was typed, by batch number.
  late final _typed = {for (final p in widget.picks) p.number: TextEditingController(text: p.quantity.toString())};
  String? _error;

  @override
  void dispose() {
    for (final c in _typed.values) {
      c.dispose();
    }
    super.dispose();
  }

  TextEditingController _controller(String number) => _typed.putIfAbsent(number, TextEditingController.new);

  static bool _invalid(String text) => text.trim().isNotEmpty && Quantity.tryParse(text, allowZero: true) == null;

  Decimal get _total =>
      _typed.values.fold(Decimal.zero, (sum, c) => sum + (Quantity.tryParse(c.text, allowZero: true) ?? Decimal.zero));

  void _use() {
    final l10n = context.l10n;
    if (_typed.values.any((c) => _invalid(c.text))) {
      setState(() => _error = l10n.stockQuantityInvalid);
      return;
    }
    if (_total != widget.quantity) {
      setState(() => _error = l10n.dispatchBatchesMustAddUp);
      return;
    }
    Navigator.of(context).pop([
      for (final e in _typed.entries)
        if (Quantity.tryParse(e.value.text) case final quantity?) BatchPick(e.key, quantity),
    ]);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final batches = ref.watch(productBatchesProvider(widget.productId));
    final of = (godownId: widget.godownId, productId: widget.productId);
    // Without seeing stock (or when it can't be read) every batch is offered.
    final stockLoad = holds(ref, 'STOCK_READ') ? ref.watch(batchStockProvider(of)) : null;
    final stock = stockLoad?.value;
    final today = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
    final shown = [
      for (final b in batches.value ?? const <ProductBatchView>[])
        if (stock == null || stock.containsKey(b.id) || _typed.containsKey(b.batchNumber)) b,
    ];
    String amount(Decimal value, String unit) => Quantity.formatWithUnit(value, unit, locale: locale);

    return FormPage(
      title: l10n.dispatchBatchesChoose,
      error: _error,
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).pop(const <BatchPick>[]),
          child: Text(l10n.dispatchBatchesAuto),
        ),
      ],
      submit: shown.isEmpty ? null : FilledButton(onPressed: _use, child: Text(l10n.dispatchBatchesUse)),
      body: switch (batches) {
        AsyncError(:final error) => ErrorView(
          error: error,
          onRetry: () => ref.invalidate(productBatchesProvider(widget.productId)),
        ),
        AsyncData() when stockLoad?.isLoading ?? false => const LoadingView(),
        AsyncData() when shown.isEmpty => EmptyView(message: l10n.dispatchBatchesNone, icon: Icons.layers_outlined),
        AsyncData() => null,
        _ => const LoadingView(),
      },
      children: [
        InfoBanner(inset: false, text: l10n.dispatchBatchesHelp),
        FormSection(
          title: widget.productName,
          children: [
            for (final b in shown)
              if (b.batchNumber case final number?)
                () {
                  final controller = _controller(number);
                  final expiry = LocalDate.tryParse(b.expiryDate);
                  final available = stock == null ? null : stock[b.id] ?? Decimal.zero;
                  final typed = Quantity.tryParse(controller.text, allowZero: true) ?? Decimal.zero;
                  final factor = widget.unitFactor;
                  return TextField(
                    key: ValueKey(number),
                    controller: controller,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                    decoration: InputDecoration(
                      labelText: l10n.stockBatchShown(number),
                      suffixText: widget.unit,
                      helperText: [
                        if (expiry != null) l10n.batchExpiresOn(expiry.format(locale)),
                        if (expiry != null && expiry.isBefore(today)) l10n.batchExpired,
                        if (available != null) l10n.dispatchBatchAvailable(amount(available, widget.baseUnit)),
                      ].join(' · '),
                      helperMaxLines: 2,
                      // A hint, not a stop: a draft may wait for stock to arrive.
                      errorText: _invalid(controller.text)
                          ? l10n.stockQuantityInvalid
                          : available != null && factor != null && typed * factor > available
                          ? l10n.dispatchBatchMoreThanStock(amount(available, widget.baseUnit))
                          : null,
                    ),
                    onChanged: (_) => setState(() => _error = null),
                  );
                }(),
            FormTotal(
              label: l10n.dispatchBatchesChosen,
              value: Text(l10n.dispatchBatchesOf(amount(_total, widget.unit), amount(widget.quantity, widget.unit))),
            ),
          ],
        ),
      ],
    );
  }
}
