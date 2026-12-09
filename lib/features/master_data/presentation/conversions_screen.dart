import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/conversion_request.dart';
import '../../../core/api/generated/models/conversion_view.dart';
import '../../../core/api/generated/models/product_detail.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../data/master_data_repository.dart';
import '../data/units.dart';
import 'common.dart';

/// Edits the other units a product is counted in ("1 BOX = 12 PCS"). Saving
/// replaces the whole list. Pops with the saved [ProductDetail].
class ConversionsScreen extends ConsumerStatefulWidget {
  const ConversionsScreen({super.key, required this.product});

  final ProductDetail product;

  @override
  ConsumerState<ConversionsScreen> createState() => _ConversionsScreenState();
}

class _Row {
  _Row({this.unit, String factor = ''}) : factor = TextEditingController(text: factor);

  String? unit;
  final TextEditingController factor;
}

class _ConversionsScreenState extends ConsumerState<ConversionsScreen> {
  final _form = GlobalKey<FormState>();
  late final List<_Row> _rows = [
    for (final c in widget.product.conversions ?? const <ConversionView>[]) _Row(unit: c.unit, factor: c.factor ?? ''),
  ];
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  String get _baseUnit => widget.product.baseUnit ?? '';

  @override
  void dispose() {
    for (final row in _rows) {
      row.factor.dispose();
    }
    super.dispose();
  }

  void _add() => setState(() => _rows.add(_Row()));

  void _remove(_Row row) => setState(() {
    _rows.remove(row);
    row.factor.dispose();
  });

  Future<void> _save() async {
    setState(() => _error = null);
    if (!_form.currentState!.validate()) return;
    final conversions = [
      for (final row in _rows) ConversionRequest(unit: row.unit!, factor: Quantity.tryParse(row.factor.text)!.toWire()),
    ];
    setState(() => _busy = true);
    try {
      final saved = await ref.read(masterDataRepositoryProvider).replaceConversions(widget.product, conversions, _key);
      if (mounted) Navigator.of(context).pop(saved);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() => _error = errorText(context.l10n, failure));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final otherUnits = productUnits.where((u) => u != _baseUnit).toList();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.conversionsTitle)),
      body: Form(
        key: _form,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(l10n.conversionsHelp(_baseUnit)),
            const SizedBox(height: 16),
            for (final row in _rows)
              Padding(
                key: ObjectKey(row),
                padding: const EdgeInsets.only(bottom: 12),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Padding(padding: EdgeInsets.only(top: 16), child: Text('1 ')), // l10n-ignore
                    Expanded(
                      flex: 4,
                      child: DropdownButtonFormField<String>(
                        initialValue: row.unit,
                        isExpanded: true,
                        items: [for (final u in otherUnits) DropdownMenuItem(value: u, child: Text(u))],
                        onChanged: _busy ? null : (u) => setState(() => row.unit = u),
                        decoration: InputDecoration(
                          labelText: l10n.conversionUnit,
                          border: const OutlineInputBorder(),
                          errorMaxLines: 2,
                        ),
                        validator: (u) {
                          if (u == null) return l10n.mdRequired;
                          return _rows.where((r) => r.unit == u).length > 1 ? l10n.conversionDuplicate : null;
                        },
                      ),
                    ),
                    const Padding(padding: EdgeInsets.fromLTRB(8, 16, 8, 0), child: Text('=')), // l10n-ignore
                    Expanded(
                      flex: 5,
                      child: TextFormField(
                        controller: row.factor,
                        enabled: !_busy,
                        keyboardType: const TextInputType.numberWithOptions(decimal: true),
                        decoration: InputDecoration(
                          labelText: l10n.conversionFactor,
                          suffixText: _baseUnit,
                          border: const OutlineInputBorder(),
                          errorMaxLines: 3,
                        ),
                        validator: (v) => Quantity.tryParse(v ?? '') == null ? l10n.conversionFactorInvalid : null,
                      ),
                    ),
                    IconButton(
                      padding: const EdgeInsets.only(top: 8),
                      icon: const Icon(Icons.delete_outline),
                      tooltip: l10n.conversionRemove,
                      onPressed: _busy ? null : () => _remove(row),
                    ),
                  ],
                ),
              ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                onPressed: _busy ? null : _add,
                icon: const Icon(Icons.add),
                label: Text(l10n.conversionAdd),
              ),
            ),
            if (_error != null) ...[
              const SizedBox(height: 16),
              Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
            ],
            const SizedBox(height: 16),
            BusyButton(busy: _busy, onPressed: _save, label: l10n.commonSave),
          ],
        ),
      ),
    );
  }
}
