import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/order_line_view.dart';
import '../../../core/api/generated/models/order_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../master_data/presentation/common.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/order_repository.dart';
import 'order_texts.dart';

/// What the quantities are for.
enum OrderQuantitiesMode {
  /// Cancel what is still to be delivered (a draft: the whole order).
  cancel,

  /// Draft a dispatch of what is still to be delivered.
  dispatch,
}

/// A line that still has something to deliver, and what was typed for it.
class _Remaining {
  _Remaining(this.line)
    : remaining = line.remainingQuantity.toDecimalOrNull() ?? Decimal.zero,
      inUnit = inLineUnit(
        line.remainingQuantity.toDecimalOrNull() ?? Decimal.zero,
        line.unitFactor.toDecimalOrNull() ?? Decimal.one,
      );

  final OrderLineView line;

  /// In the base unit.
  final Decimal remaining;

  /// In the line's unit, when it is a quantity that can be typed.
  final Decimal? inUnit;
  late final controller = TextEditingController(text: inUnit?.toString() ?? '');
  String? error;
}

/// Chooses quantities of an order's lines, by default everything that is
/// still to be delivered, to cancel them or to draft a dispatch. Pops `true`
/// once done.
class OrderQuantitiesScreen extends ConsumerStatefulWidget {
  const OrderQuantitiesScreen({super.key, required this.order, required this.mode});

  final OrderView order;
  final OrderQuantitiesMode mode;

  @override
  ConsumerState<OrderQuantitiesScreen> createState() => _OrderQuantitiesScreenState();
}

class _OrderQuantitiesScreenState extends ConsumerState<OrderQuantitiesScreen> {
  late final _lines = [
    for (final l in widget.order.lines ?? const <OrderLineView>[])
      if ((l.remainingQuantity.toDecimalOrNull() ?? Decimal.zero) > Decimal.zero) _Remaining(l),
  ];
  final _note = TextEditingController();
  final _key = CommandKey();
  bool _everything = true;
  String? _reason;
  String? _reasonError;
  String? _noteError;
  String? _error;
  bool _busy = false;

  bool get _cancelling => widget.mode == OrderQuantitiesMode.cancel;
  bool get _draft => widget.order.status?.json == OrderStatus.draft;

  @override
  void dispose() {
    _note.dispose();
    for (final l in _lines) {
      l.controller.dispose();
    }
    super.dispose();
  }

  /// The chosen quantities by line id, null for everything, or false-y
  /// (an empty map is never returned) after marking what is wrong.
  (bool ok, Map<String, Decimal>? quantities) _validate(AppLocalizations l10n) {
    _reasonError = _cancelling && _reason == null ? l10n.stockReasonRequired : null;
    _noteError = _cancelling && _reason == OrderCancelReason.other && _note.text.trim().isEmpty
        ? l10n.stockNoteRequired
        : null;
    var ok = _reasonError == null && _noteError == null;
    if (_everything || _draft) return (ok, null);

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
        line.error = l10n.orderMoreThanLeft;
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

    if (_cancelling) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(_draft ? l10n.orderCancelDraftTitle : l10n.orderCancelTitle),
          content: Text(l10n.orderCancelWarning),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonClose)),
            FilledButton(
              style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
              onPressed: () => Navigator.of(context).pop(true),
              child: Text(l10n.orderCancelAction),
            ),
          ],
        ),
      );
      if (!(confirmed ?? false) || !mounted) return;
    }

    setState(() => _busy = true);
    final repository = ref.read(orderRepositoryProvider);
    try {
      if (_cancelling) {
        await repository.cancel(widget.order, reason: _reason!, note: _note.text, quantities: quantities, key: _key);
      } else {
        final drafted = await repository.draftDispatch(
          widget.order,
          quantities: quantities,
          note: _note.text,
          key: _key,
        );
        if (mounted) await noticeIfQueued(ref, context, drafted.id);
      }
      _key.reset();
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() {
        _busy = false;
        _error = errorText(l10n, failure);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    const gap = SizedBox(height: 16);
    final title = _cancelling ? (_draft ? l10n.orderCancelDraftTitle : l10n.orderCancelTitle) : l10n.orderDispatchTitle;

    return Scaffold(
      appBar: AppBar(title: Text(title)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(
            _cancelling ? (_draft ? l10n.orderCancelDraftHelp : l10n.orderCancelHelp) : l10n.orderDispatchHelp,
            style: Theme.of(context).textTheme.bodySmall,
          ),
          if (!_draft) ...[
            gap,
            SwitchListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.orderEverythingLeft),
              value: _everything,
              onChanged: _busy ? null : (value) => setState(() => _everything = value),
            ),
          ],
          for (final line in _lines)
            Padding(
              padding: const EdgeInsets.only(bottom: 8),
              child: _everything || _draft
                  ? ListTile(
                      contentPadding: EdgeInsets.zero,
                      title: Text(line.line.productName ?? line.line.sku ?? ''),
                      subtitle: Text(line.line.sku ?? ''),
                      trailing: Text(
                        Quantity.formatWithUnit(
                          line.inUnit ?? line.remaining,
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
                        helperText: l10n.orderLeft(
                          Quantity.formatWithUnit(line.remaining, line.line.baseUnit ?? '', locale: locale),
                        ),
                        errorText: line.error,
                      ),
                    ),
            ),
          if (_cancelling) ...[
            gap,
            DropdownButtonFormField<String>(
              initialValue: _reason,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.stockReason, errorText: _reasonError),
              items: [
                for (final r in OrderCancelReason.all)
                  DropdownMenuItem(value: r, child: Text(orderCancelReasonLabel(l10n, r))),
              ],
              onChanged: _busy
                  ? null
                  : (r) => setState(() {
                      _reason = r;
                      _reasonError = null;
                    }),
            ),
          ],
          gap,
          TextField(
            controller: _note,
            enabled: !_busy,
            maxLength: 500,
            maxLines: 3,
            minLines: 1,
            decoration: InputDecoration(
              labelText: _cancelling && _reason == OrderCancelReason.other ? l10n.stockNoteNeeded : l10n.stockNote,
              errorText: _noteError,
            ),
          ),
          if (_error != null) ...[gap, Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error))],
          gap,
          BusyButton(
            busy: _busy,
            onPressed: _submit,
            label: _cancelling ? l10n.orderCancelAction : l10n.orderDispatchAction,
          ),
        ],
      ),
    );
  }
}
