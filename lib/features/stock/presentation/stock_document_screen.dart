import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/conversion_view.dart';
import '../../../core/api/generated/models/document_line_view.dart';
import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/generated/models/product_summary.dart';
import '../../../core/api/generated/models/stock_document_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/sync/connection_status.dart';
import '../../../core/sync/sync_controller.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/design.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/data/units.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/products_screen.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/stock_repository.dart';
import 'stock_batch_fields.dart';
import 'stock_texts.dart';

/// What a stock document does.
enum StockDocumentKind {
  /// Goods received into a godown.
  inward,

  /// The first stock of products in a godown.
  opening,

  /// A correction with a reason; lines may add or remove.
  adjustment,
}

/// A product being added to the document, with what was typed for it.
class _LineDraft {
  _LineDraft(this.product, {required this.add});

  final ProductSummary product;
  final quantity = TextEditingController();

  /// Null for the product's base unit.
  String? unit;

  /// Adjustments only: adds stock rather than removing it.
  bool add;

  String? error;

  /// For batch-tracked products: the batch this line is about.
  final batch = BatchDraft();

  bool get tracked => product.batchTracked ?? false;

  void dispose() {
    quantity.dispose();
    batch.dispose();
  }
}

/// Writes one stock document for one godown: received goods, opening stock
/// or an adjustment, with up to [maxStockLines] products. It is reviewed
/// before posting; once posted it cannot be edited, only corrected by an
/// adjustment. Pops `true` once posted.
class StockDocumentScreen extends ConsumerStatefulWidget {
  const StockDocumentScreen({super.key, required this.kind, this.godownId}) : correcting = null, problem = null;

  /// Opens an inward the server refused, filled in, with the [problem] it
  /// gave. Posting it again takes the refused one off the queue.
  StockDocumentScreen.correct(QueuedInward inward, {super.key, this.problem})
    : correcting = inward,
      kind = inward.opening ? StockDocumentKind.opening : StockDocumentKind.inward,
      godownId = inward.body.godownId;

  final StockDocumentKind kind;

  /// The godown to start with, e.g. the one the stock screen was filtered by.
  final String? godownId;

  final QueuedInward? correcting;
  final String? problem;

  @override
  ConsumerState<StockDocumentScreen> createState() => _StockDocumentScreenState();
}

class _StockDocumentScreenState extends ConsumerState<StockDocumentScreen> {
  late String? _godownId = widget.godownId;
  String? _reason;
  final _reference = TextEditingController();
  final _note = TextEditingController();
  final _lines = <_LineDraft>[];
  final _key = CommandKey();

  bool _busy = false;
  late String? _error = widget.problem;
  String? _godownError;
  String? _reasonError;
  String? _noteError;
  String? _linesError;

  bool get _adjusting => widget.kind == StockDocumentKind.adjustment;

  @override
  void initState() {
    super.initState();
    final inward = widget.correcting;
    if (inward == null) return;
    _reference.text = inward.body.reference ?? '';
    _note.text = inward.body.note ?? '';
    for (final (i, line) in inward.body.lines.indexed) {
      final product = inward.products[i];
      final draft = _LineDraft(product, add: false);
      draft.quantity.text = line.quantity;
      draft.unit = line.unit == product.baseUnit ? null : line.unit;
      draft.batch.number.text = line.batchNumber ?? '';
      draft.batch.made = LocalDate.tryParse(line.manufactureDate);
      draft.batch.expiry = LocalDate.tryParse(line.expiryDate);
      if (line.buyingPrice case final paise?) draft.batch.cost.text = Money.toInputText(paise);
      _lines.add(draft);
    }
  }

  @override
  void dispose() {
    _reference.dispose();
    _note.dispose();
    for (final line in _lines) {
      line.dispose();
    }
    super.dispose();
  }

  String _title(AppLocalizations l10n) => switch (widget.kind) {
    StockDocumentKind.inward => l10n.stockInwardTitle,
    StockDocumentKind.opening => l10n.stockOpeningTitle,
    StockDocumentKind.adjustment => l10n.stockAdjustTitle,
  };

  Future<void> _addProduct() async {
    final l10n = context.l10n;
    if (_lines.length >= maxStockLines) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.stockTooManyLines(maxStockLines))));
      return;
    }
    // Adjustments may write off what is left of a deactivated product.
    final product = await showProductPicker(context, includeInactive: _adjusting);
    if (product == null || !mounted) return;
    // A batch-tracked product has one line per batch.
    if (!(product.batchTracked ?? false) && _lines.any((l) => l.product.id == product.id)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.stockProductAlreadyAdded)));
      return;
    }
    final reason = _reason;
    setState(() {
      _lines.add(_LineDraft(product, add: _adjusting && reason != null && !AdjustmentReason.onlyRemoves(reason)));
      _linesError = null;
    });
  }

  void _setReason(String? reason) => setState(() {
    _reason = reason;
    _reasonError = null;
    if (reason != null && AdjustmentReason.onlyRemoves(reason)) {
      for (final line in _lines) {
        line.add = false;
      }
    }
  });

  /// The document's lines, or null after marking what is missing.
  List<StockLine>? _validate(AppLocalizations l10n) {
    var ok = true;
    _godownError = _godownId == null ? l10n.stockGodownRequired : null;
    _reasonError = _adjusting && _reason == null ? l10n.stockReasonRequired : null;
    _noteError = _adjusting && _reason == AdjustmentReason.other && _note.text.trim().isEmpty
        ? l10n.stockNoteRequired
        : null;
    _linesError = _lines.isEmpty ? l10n.stockLinesRequired : null;
    ok = _godownError == null && _reasonError == null && _noteError == null && _linesError == null;
    final seesCost = ref.read(businessAccessProvider).value?.has('PRODUCT_COST_READ') ?? false;
    final named = <(String?, String)>{};
    final result = <StockLine>[];
    for (final line in _lines) {
      final quantity = Quantity.tryParse(line.quantity.text);
      line.error = quantity == null ? l10n.stockQuantityInvalid : null;
      StockBatch? batch;
      if (line.tracked) {
        batch = line.batch.validate(
          l10n,
          batches: ref.read(productBatchesProvider(line.product.id!)).value,
          adjusting: _adjusting,
          seesCost: seesCost,
          offline: !ref.read(connectionStatusProvider),
        );
        if (batch != null && !named.add((line.product.id, batch.number.toLowerCase()))) {
          line.batch.errors = {'batchNumber': l10n.stockBatchTwice};
          batch = null;
        }
        if (batch == null) ok = false;
      }
      if (quantity == null) {
        ok = false;
        continue;
      }
      result.add(
        StockLine(
          productId: line.product.id!,
          quantity: _adjusting && !line.add ? -quantity : quantity,
          unit: line.unit,
          batch: batch,
        ),
      );
    }
    return ok ? result : null;
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final lines = _validate(l10n);
    setState(() => _error = null);
    if (lines == null) return;
    if (!await _review(lines) || !mounted) return;

    setState(() => _busy = true);
    final repository = ref.read(stockRepositoryProvider);
    final sync = ref.read(syncControllerProvider.notifier);
    try {
      final document = switch (widget.kind) {
        StockDocumentKind.adjustment => await repository.adjust(
          godownId: _godownId!,
          lines: lines,
          reason: _reason!,
          note: _note.text,
          key: _key,
        ),
        _ => await repository.inward(
          godownId: _godownId!,
          lines: lines,
          opening: widget.kind == StockDocumentKind.opening,
          reference: _reference.text,
          note: _note.text,
          key: _key,
        ),
      };
      _key.reset();
      // Straight away, so the refused one can't be sent as well.
      if (widget.correcting case final refused?) await sync.discard(refused.command);
      if (!mounted) return;
      for (final line in _lines.where((l) => l.tracked)) {
        ref.invalidate(productBatchesProvider(line.product.id!)); // it may have a new batch
      }
      setState(() => _busy = false);
      // Saved on this phone: not posted (and no balances) until it syncs.
      if (!await noticeIfQueued(ref, context, document.id)) await _showPosted(document);
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() {
        _busy = false;
        _error = errorText(l10n, failure);
        // Problems with one line come back as `lines[i].…`.
        for (final entry in failure.fieldMessages.entries) {
          final match = RegExp(r'^lines\[(\d+)\](?:\.(\w+))?').firstMatch(entry.key);
          final index = match == null ? null : int.parse(match[1]!);
          if (index == null || index >= _lines.length) continue;
          final line = _lines[index];
          final field = match![2];
          if (line.tracked && const {'batchNumber', 'expiryDate', 'manufactureDate', 'buyingPrice'}.contains(field)) {
            line.batch.errors = {...line.batch.errors, field!: entry.value};
          } else {
            line.error = entry.value;
          }
        }
      });
    }
  }

  /// Shows what is about to be posted; true to post it.
  Future<bool> _review(List<StockLine> lines) async {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final godownName = ref.read(allGodownsProvider).value?.where((g) => g.id == _godownId).firstOrNull?.name ?? '';
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(_title(l10n)),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(l10n.stockReviewGodown(godownName)),
              if (_adjusting) Text(l10n.stockReviewReason(adjustmentReasonLabel(l10n, _reason))),
              const SizedBox(height: 12),
              for (var i = 0; i < lines.length; i++)
                Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    l10n.stockReviewLine(
                      (lines[i].quantity.sign > 0 ? '+' : '') +
                          Quantity.formatWithUnit(
                            lines[i].quantity,
                            _lines[i].unit ?? _lines[i].product.baseUnit ?? '',
                            locale: locale,
                          ),
                      [
                        _lines[i].product.name ?? _lines[i].product.sku ?? l10n.stockProductUnknown,
                        if (lines[i].batch case final batch?) ...[
                          l10n.stockBatchShown(batch.number),
                          if (batch.expiryDate case final expiry?) l10n.batchExpiresOn(expiry.format(locale)),
                        ],
                      ].join(' · '),
                    ),
                  ),
                ),
              const SizedBox(height: 12),
              Text(l10n.stockReviewFinal, style: Theme.of(context).textTheme.bodySmall),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.stockPost)),
        ],
      ),
    );
    return confirmed ?? false;
  }

  Future<void> _showPosted(StockDocumentView document) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    return showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.check_circle_outline),
        title: Text(l10n.stockPostedTitle),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.stockPostedNowHave),
            const SizedBox(height: 8),
            for (final line in document.lines ?? const <DocumentLineView>[])
              if ((line.batch == null ? line.balanceAfter : line.batchBalanceAfter).toDecimalOrNull()
                  case final balance?)
                Text(
                  l10n.stockPostedLine(
                    [
                      line.sku ?? '',
                      if (line.batch?.batchNumber case final number?) l10n.stockBatchShown(number),
                    ].join(' · '),
                    Quantity.formatWithUnit(balance, line.baseUnit ?? '', locale: locale),
                  ),
                ),
            if (document.warnings?.any((w) => w.code == 'BUYING_PRICE_ABOVE_SELLING_PRICE') ?? false) ...[
              const SizedBox(height: 8),
              Text(l10n.productCostAbovePrice),
            ],
          ],
        ),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final godowns = ref.watch(allGodownsProvider);
    final list = godowns.value ?? const <GodownView>[];
    // A worker with one godown has nothing to choose.
    if (_godownId == null && list.length == 1) _godownId = list.single.id;
    final error = _error;
    final linesError = _linesError;
    // Kept loaded while the form is open, so checking it knows which batches exist.
    for (final line in _lines.where((l) => l.tracked)) {
      ref.watch(productBatchesProvider(line.product.id!));
    }

    return FormPage(
      error: error,
      title: _title(l10n),
      submit: godowns is AsyncData && list.isNotEmpty
          ? BusyButton(busy: _busy, onPressed: _submit, label: l10n.stockReview)
          : null,
      body: switch (godowns) {
        AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(allGodownsProvider)),
        AsyncData() when list.isEmpty => EmptyView(message: l10n.stockNoGodowns, icon: Icons.warehouse_outlined),
        AsyncData() => null,
        _ => const LoadingView(),
      },
      children: [
        InfoBanner(
          inset: false,
          text: switch (widget.kind) {
            StockDocumentKind.inward => l10n.stockInwardHelp,
            StockDocumentKind.opening => l10n.stockOpeningLongHelp,
            StockDocumentKind.adjustment => l10n.stockAdjustLongHelp,
          },
        ),
        FormSection(
          children: [
            DropdownButtonFormField<String>(
              initialValue: list.any((g) => g.id == _godownId) ? _godownId : null,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.stockGodown, errorText: _godownError),
              items: [for (final g in list) DropdownMenuItem(value: g.id, child: Text(g.name ?? ''))],
              onChanged: _busy
                  ? null
                  : (id) => setState(() {
                      _godownId = id;
                      _godownError = null;
                    }),
            ),
            if (_adjusting)
              DropdownButtonFormField<String>(
                initialValue: _reason,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.stockReason, errorText: _reasonError),
                items: [
                  for (final r in AdjustmentReason.all)
                    DropdownMenuItem(value: r, child: Text(adjustmentReasonLabel(l10n, r))),
                ],
                onChanged: _busy ? null : _setReason,
              )
            else
              TextField(
                controller: _reference,
                enabled: !_busy,
                maxLength: 100,
                decoration: InputDecoration(labelText: l10n.stockReference, helperText: l10n.stockReferenceHelp),
              ),
          ],
        ),
        FormSection(
          title: l10n.stockProducts,
          children: [
            for (final line in _lines)
              _LineCard(
                key: ObjectKey(line),
                line: line,
                godownId: _godownId,
                adjusting: _adjusting,
                canAdd: _reason == null || !AdjustmentReason.onlyRemoves(_reason!),
                enabled: !_busy,
                onChanged: () => setState(() {}),
                onRemove: () => setState(() {
                  _lines.remove(line);
                  line.dispose();
                }),
              ),
            if (linesError != null) Text(linesError, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            OutlinedButton.icon(
              onPressed: _busy ? null : _addProduct,
              icon: const Icon(Icons.add),
              label: Text(l10n.stockAddProduct),
            ),
          ],
        ),
        FormSection(
          children: [
            TextField(
              controller: _note,
              enabled: !_busy,
              maxLength: 500,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(
                labelText: _adjusting && _reason == AdjustmentReason.other ? l10n.stockNoteNeeded : l10n.stockNote,
                errorText: _noteError,
              ),
              onChanged: (_) {
                if (_noteError != null) setState(() => _noteError = null);
              },
            ),
          ],
        ),
      ],
    );
  }
}

class _LineCard extends ConsumerWidget {
  const _LineCard({
    super.key,
    required this.line,
    required this.godownId,
    required this.adjusting,
    required this.canAdd,
    required this.enabled,
    required this.onChanged,
    required this.onRemove,
  });

  final _LineDraft line;
  final String? godownId;
  final bool adjusting;
  final bool canAdd;
  final bool enabled;
  final VoidCallback onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final product = line.product;
    final baseUnit = product.baseUnit ?? '';
    // The units this product counts in; only the base unit until its conversions load.
    final conversions = ref.watch(productProvider(product.id!)).value?.conversions ?? const <ConversionView>[];
    final units = {baseUnit, for (final c in conversions) ?c.unit, ?line.unit};
    final theme = Theme.of(context);
    return Container(
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerLow,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: theme.colorScheme.outlineVariant.withValues(alpha: 0.5)),
      ),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const Padding(
                  padding: EdgeInsets.only(top: 8, right: 10),
                  child: AccentBadge(icon: Icons.inventory_2_outlined, accent: BrandAccent.blue, size: 36),
                ),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      Text(
                        product.name ?? l10n.stockProductUnknown,
                        style: theme.textTheme.titleSmall?.copyWith(fontWeight: FontWeight.w700),
                      ),
                      Text(
                        [?product.sku, if (product.status == productInactive) l10n.productStatusInactive].join(' · '),
                        style: theme.textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
                IconButton(
                  icon: const Icon(Icons.delete_outline),
                  tooltip: l10n.stockRemoveLine,
                  onPressed: enabled ? onRemove : null,
                ),
              ],
            ),
            if (adjusting) ...[
              const SizedBox(height: 8),
              SegmentedButton<bool>(
                segments: [
                  ButtonSegment(value: false, icon: const Icon(Icons.remove), label: Text(l10n.stockRemove)),
                  ButtonSegment(value: true, icon: const Icon(Icons.add), label: Text(l10n.stockAdd), enabled: canAdd),
                ],
                selected: {line.add},
                onSelectionChanged: enabled
                    ? (value) {
                        line.add = value.single;
                        onChanged();
                      }
                    : null,
              ),
            ],
            if (line.tracked)
              Padding(
                padding: const EdgeInsets.only(top: 12, right: 8, bottom: 4),
                child: StockBatchFields(
                  product: product,
                  draft: line.batch,
                  godownId: godownId,
                  adjusting: adjusting,
                  enabled: enabled,
                  onChanged: onChanged,
                ),
              ),
            const SizedBox(height: 8),
            Padding(
              padding: const EdgeInsets.only(right: 8),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: TextField(
                      controller: line.quantity,
                      enabled: enabled,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                      decoration: InputDecoration(labelText: l10n.stockQuantity, errorText: line.error),
                      onChanged: (_) {
                        if (line.error != null) {
                          line.error = null;
                          onChanged();
                        }
                      },
                    ),
                  ),
                  const SizedBox(width: 12),
                  SizedBox(
                    width: 110,
                    child: DropdownButtonFormField<String>(
                      initialValue: line.unit ?? baseUnit,
                      isExpanded: true,
                      decoration: InputDecoration(labelText: l10n.stockUnit),
                      items: [for (final u in units) DropdownMenuItem(value: u, child: Text(u))],
                      onChanged: enabled
                          ? (unit) {
                              line.unit = unit == baseUnit ? null : unit;
                              onChanged();
                            }
                          : null,
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
