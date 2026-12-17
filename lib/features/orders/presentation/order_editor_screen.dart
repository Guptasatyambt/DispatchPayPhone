import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/generated/models/order_charge_view.dart';
import '../../../core/api/generated/models/order_line_view.dart';
import '../../../core/api/generated/models/order_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/customers_screen.dart';
import '../../master_data/presentation/products_screen.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/order_repository.dart';
import 'charge_row.dart';

import 'product_lines.dart';

export 'product_lines.dart' show estimateLineTotal, tryParsePercent;

/// Writes a new order as a draft, or changes a draft: customer, godown,
/// dates, products with quantity, unit, price, discount and tax, and extra
/// charges. Nothing is reserved or owed until the draft is confirmed.
///
/// Pops the new order's id after creating, or `true` after saving a draft.
class OrderEditorScreen extends ConsumerStatefulWidget {
  const OrderEditorScreen({super.key, this.order});

  /// The draft being changed; null for a new order.
  final OrderView? order;

  @override
  ConsumerState<OrderEditorScreen> createState() => _OrderEditorScreenState();
}

class _OrderEditorScreenState extends ConsumerState<OrderEditorScreen> {
  late final OrderView? _order = widget.order;
  late String? _customerId = _order?.customer?.id;
  late String? _customerName = _order?.customer?.name;
  late String? _godownId = _order?.godownId;
  late LocalDate _requested =
      LocalDate.tryParse(_order?.requestedDate) ?? LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
  late LocalDate? _promised = LocalDate.tryParse(_order?.promisedDate);
  late final _note = TextEditingController(text: _order?.note ?? '');
  late final _lines = [for (final l in _order?.lines ?? const <OrderLineView>[]) ProductLineEdit.fromView(l)];
  late final _charges = [
    for (final c in _order?.charges ?? const <OrderChargeView>[]) ChargeEdit.saved(c.label ?? '', c.amount ?? 0),
  ];
  final _key = CommandKey();

  bool _busy = false;
  String? _error;
  String? _customerError;
  String? _godownError;
  String? _linesError;

  bool get _editing => _order != null;

  /// Each line's quantity in its own unit, for per-unit charges; lines without a readable quantity are left out.
  List<ChargeGoods> get _goods => [
    for (final l in _lines)
      if (Quantity.tryParse(l.quantity.text) case final q?) (quantity: q, unit: l.unit ?? l.baseUnit),
  ];

  @override
  void dispose() {
    _note.dispose();
    for (final l in _lines) {
      l.dispose();
    }
    for (final c in _charges) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _pickCustomer() async {
    final customer = await showCustomerPicker(context);
    if (customer == null || !mounted) return;
    setState(() {
      _customerId = customer.id;
      _customerName = customer.name;
      _customerError = null;
    });
  }

  Future<void> _addProduct() async {
    final l10n = context.l10n;
    if (_lines.length >= maxOrderLines) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.orderTooManyLines(maxOrderLines))));
      return;
    }
    final product = await showProductPicker(context);
    if (product == null || !mounted) return;
    if (_lines.any((l) => l.productId == product.id)) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.stockProductAlreadyAdded)));
      return;
    }
    setState(() {
      _lines.add(
        ProductLineEdit(
          productId: product.id!,
          productName: product.name ?? '',
          sku: product.sku ?? '',
          baseUnit: product.baseUnit ?? '',
        ),
      );
      _linesError = null;
    });
  }

  Future<void> _pickDate({required bool promised}) async {
    final current = promised ? (_promised ?? _requested) : _requested;
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(current.year + 2, 12, 31),
    );
    if (picked == null || !mounted) return;
    setState(() {
      if (promised) {
        _promised = LocalDate.fromDateTime(picked);
      } else {
        _requested = LocalDate.fromDateTime(picked);
      }
    });
  }

  /// The order to send, or null after marking what is wrong.
  OrderDraft? _validate(AppLocalizations l10n) {
    _customerError = _customerId == null ? l10n.orderCustomerRequired : null;
    _godownError = _godownId == null ? l10n.stockGodownRequired : null;
    _linesError = _lines.isEmpty ? l10n.stockLinesRequired : null;
    var ok = _customerError == null && _godownError == null && _linesError == null;

    final lines = <OrderLineDraft>[];
    for (final line in _lines) {
      final draft = line.validate(l10n);
      if (draft == null) {
        ok = false;
      } else {
        lines.add(draft);
      }
    }

    final charges = <OrderChargeDraft>[];
    final goods = _goods;
    for (final charge in _charges) {
      final amount = charge.validate(l10n, goods);
      if (amount == null) {
        ok = false;
        continue;
      }
      charges.add(OrderChargeDraft(label: charge.storedLabel(), amount: amount));
    }

    if (!ok) return null;
    final note = _note.text.trim();
    return OrderDraft(
      customerId: _customerId!,
      godownId: _godownId!,
      requestedDate: _requested,
      promisedDate: _promised,
      note: note.isEmpty ? null : note,
      lines: lines,
      charges: charges,
    );
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final draft = _validate(l10n);
    setState(() => _error = null);
    if (draft == null) return;
    setState(() => _busy = true);
    final repository = ref.read(orderRepositoryProvider);
    try {
      final order = _editing
          ? await repository.updateDraft(_order!, draft, _key)
          : await repository.create(draft, _key);
      _key.reset();
      if (!mounted) return;
      // Saved on this phone: it is sent when the phone is back online.
      await noticeIfQueued(ref, context, order.id);
      if (!mounted) return;
      if (_editing) {
        ref.invalidate(orderProvider(order.id!));
        Navigator.of(context).pop(true);
      } else {
        Navigator.of(context).pop(order.id);
      }
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.versionConflict || failure.code == ErrorCodes.invalidOrderState) {
        // Someone else changed or confirmed it meanwhile: show them the order as it is now.
        ref.invalidate(orderProvider(_order!.id!));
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
    final locale = Localizations.localeOf(context).toLanguageTag();
    final godowns = ref.watch(allGodownsProvider);
    final list = godowns.value ?? const <GodownView>[];
    if (_godownId == null && list.length == 1) _godownId = list.single.id;
    const gap = SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(title: Text(_editing ? l10n.orderEditTitle : l10n.orderNew)),
      body: switch (godowns) {
        AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(allGodownsProvider)),
        AsyncData() when list.isEmpty => EmptyView(message: l10n.stockNoGodowns, icon: Icons.warehouse_outlined),
        AsyncData() => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            InputDecorator(
              decoration: InputDecoration(labelText: l10n.orderCustomer, errorText: _customerError),
              child: InkWell(
                onTap: _busy ? null : _pickCustomer,
                child: Row(
                  children: [
                    Expanded(child: Text(_customerName ?? l10n.orderChooseCustomer)),
                    const Icon(Icons.arrow_drop_down),
                  ],
                ),
              ),
            ),
            gap,
            DropdownButtonFormField<String>(
              initialValue: list.any((g) => g.id == _godownId) ? _godownId : null,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.orderGodown, errorText: _godownError),
              items: [for (final g in list) DropdownMenuItem(value: g.id, child: Text(g.name ?? ''))],
              onChanged: _busy
                  ? null
                  : (id) => setState(() {
                      _godownId = id;
                      _godownError = null;
                    }),
            ),
            gap,
            Row(
              children: [
                Expanded(
                  child: DateField(
                    label: l10n.orderRequestedDate,
                    value: _requested.format(locale),
                    onTap: _busy ? null : () => _pickDate(promised: false),
                  ),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: DateField(
                    label: l10n.orderPromisedDate,
                    value: _promised?.format(locale) ?? l10n.orderNoDate,
                    onTap: _busy ? null : () => _pickDate(promised: true),
                    onClear: _promised == null || _busy ? null : () => setState(() => _promised = null),
                  ),
                ),
              ],
            ),
            SectionHeader(l10n.stockProducts),
            for (final line in _lines)
              ProductLineCard(
                key: ObjectKey(line),
                line: line,
                enabled: !_busy,
                onChanged: () => setState(() {}),
                onRemove: () => setState(() {
                  _lines.remove(line);
                  line.dispose();
                }),
              ),
            if (_linesError != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(_linesError!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            Align(
              alignment: Alignment.centerLeft,
              child: OutlinedButton.icon(
                onPressed: _busy ? null : _addProduct,
                icon: const Icon(Icons.add),
                label: Text(l10n.stockAddProduct),
              ),
            ),
            SectionHeader(l10n.orderCharges),
            for (final charge in _charges)
              ChargeRow(
                key: ObjectKey(charge),
                charge: charge,
                goods: _goods,
                enabled: !_busy,
                onChanged: () => setState(() {}),
                onRemove: () => setState(() {
                  _charges.remove(charge);
                  charge.dispose();
                }),
              ),
            if (_charges.length < maxOrderCharges)
              Align(
                alignment: Alignment.centerLeft,
                child: TextButton.icon(
                  onPressed: _busy ? null : () => setState(() => _charges.add(ChargeEdit())),
                  icon: const Icon(Icons.add),
                  label: Text(l10n.orderAddCharge),
                ),
              ),
            gap,
            TextField(
              controller: _note,
              enabled: !_busy,
              maxLength: 500,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(labelText: l10n.stockNote),
            ),
            LinesEstimate(lines: _lines, charges: _charges, goods: _goods),
            if (_error != null) ...[gap, Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error))],
            gap,
            Text(l10n.orderDraftNote, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 8),
            BusyButton(busy: _busy, onPressed: _save, label: l10n.orderSaveDraft),
          ],
        ),
        _ => const LoadingView(),
      },
    );
  }
}
