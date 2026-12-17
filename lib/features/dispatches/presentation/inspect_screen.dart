import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/return_line_view.dart';
import '../../../core/api/generated/models/return_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../master_data/presentation/common.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/dispatch_repository.dart';
import 'dispatch_texts.dart';

/// A returned line being inspected: how much goes back into stock (in the
/// line's unit) and why the rest is written off.
class _Inspected {
  _Inspected(this.line) : returned = line.quantity.toDecimalOrNull() ?? Decimal.zero;

  final ReturnLineView line;
  final Decimal returned;
  late final restock = TextEditingController(text: returned.toString());
  String? writeOffReason;
  String? error;
  String? reasonError;

  /// What was typed, when it is a valid quantity.
  Decimal? get typed => Quantity.tryParse(restock.text, allowZero: true);

  bool get writesOff {
    final quantity = typed;
    return quantity != null && quantity < returned;
  }
}

/// Inspects a received return, once: per line how much goes back into
/// stock; the rest is written off with a reason. Pops `true` once saved, or
/// `false` when the return was inspected meanwhile.
class InspectScreen extends ConsumerStatefulWidget {
  const InspectScreen({super.key, required this.returned});

  final ReturnView returned;

  @override
  ConsumerState<InspectScreen> createState() => _InspectScreenState();
}

class _InspectScreenState extends ConsumerState<InspectScreen> {
  late final _lines = [for (final l in widget.returned.lines ?? const <ReturnLineView>[]) _Inspected(l)];
  final _note = TextEditingController();
  late String _creditNote = widget.returned.creditNoteDecision?.json ?? CreditNoteDecision.pending;
  final _key = CommandKey();
  bool _busy = false;
  String? _error;
  String? _noteError;

  /// Writing anything off as Other needs a note saying what happened.
  bool get _noteNeeded => _lines.any((l) => l.writesOff && l.writeOffReason == WriteOffReason.other);

  @override
  void dispose() {
    _note.dispose();
    for (final l in _lines) {
      l.restock.dispose();
    }
    super.dispose();
  }

  bool _validate(AppLocalizations l10n) {
    var ok = true;
    for (final line in _lines) {
      final quantity = line.typed;
      line.error = quantity == null
          ? l10n.stockQuantityInvalid
          : quantity > line.returned
          ? l10n.inspectMoreThanReturned
          : null;
      line.reasonError = line.error == null && line.writesOff && line.writeOffReason == null
          ? l10n.inspectWriteOffRequired
          : null;
      if (line.error != null || line.reasonError != null) ok = false;
    }
    _noteError = _noteNeeded && _note.text.trim().isEmpty ? l10n.stockNoteRequired : null;
    return ok && _noteError == null;
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    setState(() => _error = null);
    final ok = _validate(l10n);
    setState(() {});
    if (!ok) return;

    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.inspectTitle),
        content: Text(l10n.inspectFinal),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.inspectSave)),
        ],
      ),
    );
    if (!(confirmed ?? false) || !mounted) return;

    setState(() => _busy = true);
    try {
      await ref
          .read(dispatchRepositoryProvider)
          .inspect(
            widget.returned,
            lines: {
              for (final l in _lines)
                l.line.id!: (restock: l.typed!, writeOffReason: l.writesOff ? l.writeOffReason : null),
            },
            note: _note.text,
            creditNoteDecision: _creditNote,
            key: _key,
          );
      _key.reset();
      if (mounted) await noticeIfQueued(ref, context, widget.returned.id);
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.versionConflict || failure.code == ErrorCodes.invalidReturnState) {
        // Inspected or changed meanwhile: show the return as it is now.
        setState(() => _busy = false);
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(failureMessage(l10n, failure)),
            actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
          ),
        );
        if (mounted) Navigator.of(context).pop(false);
        return;
      }
      setState(() {
        _busy = false;
        _error = errorText(l10n, failure);
        for (final entry in failure.fieldMessages.entries) {
          final match = RegExp(r'^lines\[(\d+)\]').firstMatch(entry.key);
          final index = match == null ? null : int.parse(match[1]!);
          if (index != null && index < _lines.length) _lines[index].error = entry.value;
        }
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    const gap = SizedBox(height: 16);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.inspectTitle)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.inspectHelp, style: Theme.of(context).textTheme.bodySmall),
          for (final line in _lines)
            Card(
              margin: const EdgeInsets.only(top: 12),
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 12, 12, 8),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(line.line.productName ?? line.line.sku ?? '', style: Theme.of(context).textTheme.titleMedium),
                    Text(
                      l10n.inspectReturned(
                        Quantity.formatWithUnit(line.returned, line.line.unit ?? '', locale: locale),
                      ),
                      style: Theme.of(context).textTheme.bodySmall,
                    ),
                    const SizedBox(height: 8),
                    TextField(
                      controller: line.restock,
                      enabled: !_busy,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                      decoration: InputDecoration(
                        labelText: l10n.inspectRestock,
                        suffixText: line.line.unit,
                        errorText: line.error,
                      ),
                      onChanged: (_) => setState(() => line.error = null),
                    ),
                    if (line.writesOff) ...[
                      const SizedBox(height: 8),
                      DropdownButtonFormField<String>(
                        initialValue: line.writeOffReason,
                        isExpanded: true,
                        decoration: InputDecoration(labelText: l10n.inspectWriteOffReason, errorText: line.reasonError),
                        items: [
                          for (final r in WriteOffReason.all)
                            DropdownMenuItem(value: r, child: Text(writeOffReasonLabel(l10n, r))),
                        ],
                        onChanged: _busy
                            ? null
                            : (r) => setState(() {
                                line.writeOffReason = r;
                                line.reasonError = null;
                              }),
                      ),
                    ],
                  ],
                ),
              ),
            ),
          gap,
          DropdownButtonFormField<String>(
            initialValue: _creditNote,
            isExpanded: true,
            decoration: InputDecoration(labelText: l10n.creditNote),
            items: [
              for (final d in CreditNoteDecision.all) DropdownMenuItem(value: d, child: Text(creditNoteLabel(l10n, d))),
            ],
            onChanged: _busy ? null : (d) => setState(() => _creditNote = d ?? CreditNoteDecision.pending),
          ),
          if (_creditNote == CreditNoteDecision.required)
            Padding(
              padding: const EdgeInsets.only(top: 8),
              child: Text(l10n.inspectCreditNoteAuto, style: Theme.of(context).textTheme.bodySmall),
            ),
          gap,
          TextField(
            controller: _note,
            enabled: !_busy,
            maxLength: 500,
            maxLines: 3,
            minLines: 1,
            decoration: InputDecoration(
              labelText: _noteNeeded ? l10n.inspectNoteNeeded : l10n.inspectNote,
              errorText: _noteError,
            ),
            onChanged: (_) {
              if (_noteError != null) setState(() => _noteError = null);
            },
          ),
          if (_error != null) ...[gap, Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error))],
          gap,
          BusyButton(busy: _busy, onPressed: _submit, label: l10n.inspectSave),
        ],
      ),
    );
  }
}
