import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/dispatch_line_view.dart';
import '../../../core/api/generated/models/dispatch_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/design.dart';
import '../../master_data/presentation/common.dart';
import '../../orders/data/order_repository.dart' show inLineUnit;
import '../../payments/presentation/claims_screen.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/dispatch_repository.dart';
import 'dispatch_texts.dart';

/// What the quantities are for.
enum DispatchQuantitiesMode {
  /// Take back what was dispatched by mistake (within the reversal window).
  reverse,

  /// Record goods the customer sent back.
  returnGoods,
}

/// A line that still has goods with the customer, and what was typed for it.
class _Outstanding {
  _Outstanding(this.line)
    : outstanding = line.outstandingQuantity.toDecimalOrNull() ?? Decimal.zero,
      inUnit = inLineUnit(
        line.outstandingQuantity.toDecimalOrNull() ?? Decimal.zero,
        line.unitFactor.toDecimalOrNull() ?? Decimal.one,
      );

  final DispatchLineView line;

  /// In the base unit.
  final Decimal outstanding;

  /// In the line's unit, when it is a quantity that can be typed.
  final Decimal? inUnit;
  late final controller = TextEditingController(text: inUnit?.toString() ?? '');
  String? error;
}

/// Chooses quantities of a confirmed dispatch's lines, up to what is still
/// with the customer, to reverse them or to record a return. Pops `true`
/// after a reversal, or the new return's id.
class DispatchQuantitiesScreen extends ConsumerStatefulWidget {
  const DispatchQuantitiesScreen({super.key, required this.dispatch, required this.mode});

  final DispatchView dispatch;
  final DispatchQuantitiesMode mode;

  @override
  ConsumerState<DispatchQuantitiesScreen> createState() => _DispatchQuantitiesScreenState();
}

class _DispatchQuantitiesScreenState extends ConsumerState<DispatchQuantitiesScreen> {
  late final _lines = [
    for (final l in widget.dispatch.lines ?? const <DispatchLineView>[])
      if ((l.outstandingQuantity.toDecimalOrNull() ?? Decimal.zero) > Decimal.zero) _Outstanding(l),
  ];
  final _note = TextEditingController();
  final _key = CommandKey();
  bool _everything = true;
  String? _reason;
  String _creditNote = CreditNoteDecision.pending;
  String? _reasonError;
  String? _noteError;
  String? _error;
  bool _busy = false;

  bool get _reversing => widget.mode == DispatchQuantitiesMode.reverse;

  /// Typing quantities: always for a return, or a part of a reversal.
  bool get _typing => !_reversing || !_everything;

  @override
  void dispose() {
    _note.dispose();
    for (final l in _lines) {
      l.controller.dispose();
    }
    super.dispose();
  }

  /// The chosen quantities by dispatch line id (null: everything), or not ok
  /// after marking what is wrong.
  (bool ok, Map<String, Decimal>? quantities) _validate(AppLocalizations l10n) {
    _reasonError = _reversing && _reason == null ? l10n.stockReasonRequired : null;
    _noteError = _reversing && _reason == ReversalReason.other && _note.text.trim().isEmpty
        ? l10n.stockNoteRequired
        : null;
    var ok = _reasonError == null && _noteError == null;
    if (!_typing) return (ok, null);

    final chosen = <String, Decimal>{};
    for (final line in _lines) {
      line.error = null;
      final text = line.controller.text.trim();
      if (text.isEmpty) continue;
      final quantity = Quantity.tryParse(text, allowZero: true);
      if (quantity == null) {
        line.error = l10n.stockQuantityInvalid;
        ok = false;
      } else if (line.inUnit != null && quantity > line.inUnit!) {
        line.error = l10n.dispatchMoreThanWithCustomer;
        ok = false;
      } else if (quantity > Decimal.zero) {
        chosen[line.line.id!] = quantity;
      }
    }
    if (ok && chosen.isEmpty) {
      _error = l10n.orderNothingChosen;
      ok = false;
    }
    return (ok, chosen);
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    setState(() => _error = null);
    final (ok, quantities) = _validate(l10n);
    setState(() {});
    if (!ok) return;

    if (_reversing) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.dispatchReverseTitle),
          content: Text(l10n.orderCancelWarning),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonClose)),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.dispatchReverse),
            ),
          ],
        ),
      );
      if (!(confirmed ?? false) || !mounted) return;
    }

    setState(() => _busy = true);
    final repository = ref.read(dispatchRepositoryProvider);
    try {
      final Object result;
      if (_reversing) {
        await repository.reverse(
          widget.dispatch,
          reason: _reason!,
          note: _note.text,
          quantities: quantities,
          key: _key,
        );
        result = true;
      } else {
        final returned = await repository.recordReturn(
          widget.dispatch,
          quantities: quantities!,
          note: _note.text,
          creditNoteDecision: _creditNote,
          key: _key,
        );
        result = returned.id!;
        if (mounted) await noticeIfQueued(ref, context, returned.id);
      }
      _key.reset();
      if (mounted) Navigator.of(context).pop(result);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() {
        _busy = false;
        _error =
            _reversing && failure.code == ErrorCodes.conflict && _lines.any((l) => (l.line.batches ?? const []).isEmpty)
            ? l10n.dispatchBeforeBatches
            : errorText(l10n, failure);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final title = _reversing ? l10n.dispatchReverseTitle : l10n.returnRecord;
    final error = _error;

    return FormPage(
      error: error,
      title: title,
      submit: BusyButton(
        busy: _busy,
        onPressed: _lines.isEmpty ? null : _submit,
        label: _reversing ? l10n.dispatchReverse : l10n.returnRecord,
      ),
      children: [
        InfoBanner(inset: false, text: _reversing ? l10n.dispatchReverseHelp : l10n.returnHelp),
        FormSection(
          title: l10n.stockProducts,
          children: [
            if (_lines.isEmpty) Text(l10n.dispatchNothingOut),
            if (_reversing && _lines.isNotEmpty)
              SwitchListTile(
                contentPadding: EdgeInsets.zero,
                title: Text(l10n.dispatchEverythingOut),
                value: _everything,
                onChanged: _busy ? null : (value) => setState(() => _everything = value),
              ),
            for (final line in _lines)
              !_typing
                  ? FormLine(
                      title: line.line.productName ?? line.line.sku ?? '',
                      subtitle: line.line.sku,
                      trailing: Text(
                        Quantity.formatWithUnit(
                          line.inUnit ?? line.outstanding,
                          (line.inUnit == null ? line.line.baseUnit : line.line.unit) ?? '',
                          locale: locale,
                        ),
                      ),
                    )
                  : TextField(
                      controller: line.controller,
                      enabled: !_busy,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                      decoration: InputDecoration(
                        labelText: line.line.productName ?? line.line.sku ?? '',
                        suffixText: line.line.unit,
                        helperText: l10n.dispatchWithCustomer(
                          Quantity.formatWithUnit(line.outstanding, line.line.baseUnit ?? '', locale: locale),
                        ),
                        errorText: line.error,
                      ),
                    ),
          ],
        ),
        FormSection(
          children: [
            if (_reversing)
              DropdownButtonFormField<String>(
                initialValue: _reason,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.stockReason, errorText: _reasonError),
                items: [
                  for (final r in ReversalReason.all)
                    DropdownMenuItem(value: r, child: Text(reversalReasonLabel(l10n, r))),
                ],
                onChanged: _busy
                    ? null
                    : (r) => setState(() {
                        _reason = r;
                        _reasonError = null;
                      }),
              )
            else
              DropdownButtonFormField<String>(
                initialValue: _creditNote,
                isExpanded: true,
                decoration: InputDecoration(labelText: l10n.creditNote),
                items: [
                  for (final d in CreditNoteDecision.all)
                    DropdownMenuItem(value: d, child: Text(creditNoteLabel(l10n, d))),
                ],
                onChanged: _busy ? null : (d) => setState(() => _creditNote = d ?? CreditNoteDecision.pending),
              ),
            TextField(
              controller: _note,
              enabled: !_busy,
              maxLength: 500,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(
                labelText: _reversing && _reason == ReversalReason.other ? l10n.stockNoteNeeded : l10n.stockNote,
                errorText: _noteError,
              ),
            ),
          ],
        ),
      ],
    );
  }
}
