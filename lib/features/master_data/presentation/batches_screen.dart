import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/product_batch_view.dart';
import '../../../core/api/generated/models/product_detail.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../payments/presentation/payment_form.dart';
import '../data/master_data_repository.dart';
import 'common.dart';

/// Every batch of a batch-tracked product, soonest expiry first. Batches are
/// created by receiving stock and never deleted; members with
/// `PRODUCT_MANAGE` tap one to correct it.
class BatchesScreen extends ConsumerWidget {
  const BatchesScreen({super.key, required this.product});

  final ProductDetail product;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final id = product.id!;
    final batches = ref.watch(productBatchesProvider(id));
    final canManage = holds(ref, 'PRODUCT_MANAGE');
    final today = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
    return Scaffold(
      appBar: AppBar(title: Text(l10n.batchesTitle)),
      body: switch (batches) {
        AsyncData(:final value) => RefreshIndicator(
          onRefresh: () => ref.refresh(productBatchesProvider(id).future),
          child: value.isEmpty
              ? ListView(
                  children: [EmptyView(message: l10n.batchesEmpty, icon: Icons.layers_outlined)],
                )
              : ListView(
                  padding: designPagePadding,
                  children: [
                    DetailSection(
                      title: product.name ?? '',
                      children: [
                        for (final batch in value)
                          _BatchTile(
                            batch: batch,
                            unit: product.baseUnit ?? '',
                            today: today,
                            onTap: canManage
                                ? () => pushPage<void>(context, BatchFormScreen(product: product, batch: batch))
                                : null,
                          ),
                      ],
                    ),
                  ],
                ),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(productBatchesProvider(id))),
        _ => const LoadingView(),
      },
    );
  }
}

class _BatchTile extends StatelessWidget {
  const _BatchTile({required this.batch, required this.unit, required this.today, this.onTap});

  final ProductBatchView batch;
  final String unit;
  final LocalDate today;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final expiry = LocalDate.tryParse(batch.expiryDate);
    final made = LocalDate.tryParse(batch.manufactureDate);
    final cost = batch.cost?.buyingPrice;
    return ListTile(
      title: Text(batch.batchNumber ?? ''),
      subtitle: Text(
        [
          if (expiry != null) l10n.batchExpiresOn(expiry.format(locale)),
          if (made != null) l10n.batchMadeOn(made.format(locale)),
          if (cost != null) l10n.batchCostPer(Money.format(cost, locale: locale), unit),
          if (hasHighCost(batch.warnings)) l10n.productCostAbovePrice,
        ].join('\n'),
      ),
      // Goods are good through their expiry date.
      trailing: expiry != null && expiry.isBefore(today)
          ? StatusChip(label: l10n.batchExpired, tone: StatusTone.danger)
          : onTap == null
          ? null
          : const Icon(Icons.edit_outlined),
      onTap: onTap,
    );
  }
}

/// Picks a batch's expiry date, or its manufacture date (never after today).
Future<LocalDate?> pickBatchDate(
  BuildContext context, {
  required LocalDate today,
  required LocalDate? current,
  required bool expiry,
}) async {
  final from = current ?? today;
  final last = expiry ? DateTime(today.year + 30, 12, 31) : DateTime(today.year, today.month, today.day);
  final start = DateTime(from.year, from.month, from.day);
  final picked = await showDatePicker(
    context: context,
    initialDate: start.isAfter(last) ? last : start,
    firstDate: DateTime(2000),
    lastDate: last,
  );
  return picked == null ? null : LocalDate.fromDateTime(picked);
}

/// Corrects a batch: its number, dates and (with `PRODUCT_COST_READ`) buying
/// price. Stock already posted to it stays where it is.
class BatchFormScreen extends ConsumerStatefulWidget {
  const BatchFormScreen({super.key, required this.product, required this.batch});

  final ProductDetail product;
  final ProductBatchView batch;

  @override
  ConsumerState<BatchFormScreen> createState() => _BatchFormScreenState();
}

class _BatchFormScreenState extends ConsumerState<BatchFormScreen> {
  late final _number = TextEditingController(text: widget.batch.batchNumber);
  late final _cost = TextEditingController(
    text: switch (widget.batch.cost?.buyingPrice) {
      final paise? => Money.toInputText(paise),
      null => '',
    },
  );
  late LocalDate? _made = LocalDate.tryParse(widget.batch.manufactureDate);
  late LocalDate? _expiry = LocalDate.tryParse(widget.batch.expiryDate);
  final _key = CommandKey();
  bool _busy = false;
  String? _error;
  Map<String, String> _fieldErrors = const {};

  @override
  void dispose() {
    _number.dispose();
    _cost.dispose();
    super.dispose();
  }

  Future<void> _pick({required bool expiry}) async {
    final date = await pickBatchDate(
      context,
      today: LocalDate.fromDateTime(ref.read(clockProvider)().toLocal()),
      current: expiry ? _expiry : _made,
      expiry: expiry,
    );
    if (date == null || !mounted) return;
    setState(() {
      expiry ? _expiry = date : _made = date;
      _fieldErrors = {..._fieldErrors}
        ..remove('expiryDate')
        ..remove('manufactureDate');
    });
  }

  Future<void> _save(bool seesCost) async {
    final l10n = context.l10n;
    final number = _number.text.trim();
    final costText = _cost.text.trim();
    final cost = costText.isEmpty ? null : Money.tryParseRupees(costText);
    final made = _made;
    final expiry = _expiry;
    setState(() {
      _error = null;
      _fieldErrors = {
        if (number.isEmpty) 'batchNumber': l10n.mdRequired,
        if (expiry == null) 'expiryDate': l10n.mdRequired,
        if (made != null && expiry != null && made.isAfter(expiry)) 'manufactureDate': l10n.batchMadeAfterExpiry,
        if (seesCost && costText.isNotEmpty && cost == null) 'buyingPrice': l10n.mdAmountInvalid,
      };
    });
    if (_fieldErrors.isNotEmpty) return;

    final batch = widget.batch;
    final changes = patchOf(
      {
        'batchNumber': batch.batchNumber,
        'manufactureDate': batch.manufactureDate,
        'expiryDate': batch.expiryDate,
        // Sent only by those who may see it: for others it would be refused.
        if (seesCost) 'buyingPrice': batch.cost?.buyingPrice,
      },
      {
        'batchNumber': number,
        'manufactureDate': made?.toWire(),
        'expiryDate': expiry!.toWire(),
        if (seesCost) 'buyingPrice': cost,
      },
    );
    if (changes.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    setState(() => _busy = true);
    final productId = widget.product.id!;
    try {
      await ref.read(masterDataRepositoryProvider).updateBatch(productId, batch, changes, _key);
      ref.invalidate(productBatchesProvider(productId));
      if (mounted) Navigator.of(context).pop();
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.versionConflict || failure.code == ErrorCodes.notFound) {
        // Someone else corrected it first: back to the list as it is now.
        ref.invalidate(productBatchesProvider(productId));
        showFailureSnackBar(context, failure);
        Navigator.of(context).pop();
        return;
      }
      setState(() {
        if (failure.code == ErrorCodes.conflict && changes.containsKey('batchNumber')) {
          _fieldErrors = {'batchNumber': l10n.batchNumberTaken};
        } else {
          _fieldErrors = failure.fieldMessages;
          _error = failure.fieldErrors.isEmpty ? errorText(l10n, failure) : null;
        }
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final seesCost = holds(ref, 'PRODUCT_COST_READ');
    return FormPage(
      title: l10n.batchEdit,
      error: _error,
      submit: BusyButton(busy: _busy, onPressed: () => _save(seesCost), label: l10n.commonSave),
      children: [
        FormSection(
          help: l10n.batchEditHelp,
          children: [
            TextField(
              controller: _number,
              enabled: !_busy,
              maxLength: 64,
              autocorrect: false,
              decoration: InputDecoration(
                labelText: l10n.batchNumber,
                errorText: _fieldErrors['batchNumber'],
                errorMaxLines: 3,
              ),
            ),
            PickerField(
              label: l10n.batchExpiryDate,
              text: _expiry?.format(locale) ?? l10n.batchNoDate,
              error: _fieldErrors['expiryDate'],
              onTap: _busy ? null : () => _pick(expiry: true),
            ),
            PickerField(
              label: l10n.batchManufactureDate,
              text: _made?.format(locale) ?? l10n.batchNoDate,
              error: _fieldErrors['manufactureDate'],
              onTap: _busy ? null : () => _pick(expiry: false),
              trailing: _made == null || _busy
                  ? null
                  : GestureDetector(
                      onTap: () => setState(() => _made = null),
                      child: Icon(Icons.clear, size: 18, semanticLabel: l10n.batchClearDate),
                    ),
            ),
            if (seesCost)
              TextField(
                controller: _cost,
                enabled: !_busy,
                keyboardType: const TextInputType.numberWithOptions(decimal: true),
                decoration: InputDecoration(
                  labelText: l10n.productBuyingPricePer(widget.product.baseUnit ?? ''),
                  prefixText: '₹ ', // l10n-ignore
                  errorText: _fieldErrors['buyingPrice'],
                  errorMaxLines: 3,
                ),
              ),
          ],
        ),
      ],
    );
  }
}
