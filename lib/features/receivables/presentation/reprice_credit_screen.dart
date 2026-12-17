import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/credit_line_view.dart';
import '../../../core/api/generated/models/credit_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../master_data/presentation/common.dart';
import '../data/receivables_repository.dart';

/// Changes the prices of the returned goods on a pending credit note built
/// from a return. Each price is per the invoice line's unit; the amount
/// follows. Pops the credit note as saved.
class RepriceCreditScreen extends ConsumerStatefulWidget {
  const RepriceCreditScreen({super.key, required this.credit});

  final CreditView credit;

  @override
  ConsumerState<RepriceCreditScreen> createState() => _RepriceCreditScreenState();
}

class _RepriceCreditScreenState extends ConsumerState<RepriceCreditScreen> {
  late final List<CreditLineView> _lines = widget.credit.lines ?? const [];
  late final _prices = [
    for (final l in _lines) TextEditingController(text: l.unitPrice == null ? '' : Money.toInputText(l.unitPrice!)),
  ];
  late final _errors = List<String?>.filled(_lines.length, null);
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    for (final c in _prices) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final changed = <String, int>{};
    var ok = true;
    for (var i = 0; i < _lines.length; i++) {
      final price = Money.tryParseRupees(_prices[i].text.trim());
      _errors[i] = price == null ? l10n.orderPriceInvalid : null;
      if (price == null) {
        ok = false;
      } else if (price != _lines[i].unitPrice) {
        changed[_lines[i].id!] = price;
      }
    }
    setState(() => _error = null);
    if (!ok) return;
    if (changed.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    setState(() => _busy = true);
    try {
      final saved = await ref.read(receivablesRepositoryProvider).repriceCreditNote(widget.credit, changed, _key);
      _key.reset();
      if (mounted) Navigator.of(context).pop(saved);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.versionConflict || failure.code == ErrorCodes.invalidApprovalState) {
        // Decided or changed meanwhile: show the credit note as it is now.
        setState(() => _busy = false);
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(failureMessage(l10n, failure)),
            actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
          ),
        );
        if (mounted) Navigator.of(context).pop();
        return;
      }
      setState(() {
        _busy = false;
        _error = errorText(l10n, failure);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.creditReprice)),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          Text(l10n.creditRepriceHelp, style: theme.textTheme.bodySmall),
          const SizedBox(height: 8),
          for (var i = 0; i < _lines.length; i++)
            Card(
              margin: const EdgeInsets.only(bottom: 8),
              child: Padding(
                padding: const EdgeInsets.all(12),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(_lines[i].productName ?? '', style: theme.textTheme.titleMedium),
                    Text(
                      [
                        _lines[i].sku ?? '',
                        if (_lines[i].quantity.toDecimalOrNull() case final q?)
                          Quantity.formatWithUnit(q, _lines[i].unit ?? '', locale: locale),
                      ].join(' · '),
                      style: theme.textTheme.bodySmall,
                    ),
                    TextField(
                      controller: _prices[i],
                      enabled: !_busy,
                      keyboardType: const TextInputType.numberWithOptions(decimal: true),
                      inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
                      decoration: InputDecoration(
                        labelText: l10n.orderPricePer(_lines[i].priceUnit ?? _lines[i].unit ?? ''),
                        prefixText: '₹', // l10n-ignore
                        errorText: _errors[i],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (_error != null) ...[
            const SizedBox(height: 8),
            Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
          ],
          const SizedBox(height: 16),
          BusyButton(busy: _busy, onPressed: _save, label: l10n.commonSave),
        ],
      ),
    );
  }
}
