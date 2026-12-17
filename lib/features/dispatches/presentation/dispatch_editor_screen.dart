import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/conversion_view.dart';
import '../../../core/api/generated/models/dispatch_line_view.dart';
import '../../../core/api/generated/models/dispatch_view.dart';
import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/customers_screen.dart';
import '../../master_data/presentation/products_screen.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/dispatch_repository.dart';

/// A line being written: of an order line (its unit is fixed), or of a
/// product (any of its units).
class _Line {
  _Line({
    required this.productId,
    required this.name,
    required this.sku,
    required this.baseUnit,
    this.orderLineId,
    this.unit,
    String quantity = '',
  }) : quantity = TextEditingController(text: quantity);

  final String productId;
  final String name;
  final String? sku;
  final String baseUnit;
  final String? orderLineId;
  final TextEditingController quantity;

  /// Null for the base unit; an order line's own unit.
  String? unit;
  String? error;

  bool get ofOrder => orderLineId != null;
}

/// Writes a dispatch draft: a new one without an order, or changes to a
/// draft (an order's draft keeps its customer, godown and order lines). No
/// stock moves until it is confirmed. Pops the new dispatch's id once
/// created, or `true` once a draft is saved.
class DispatchEditorScreen extends ConsumerStatefulWidget {
  const DispatchEditorScreen({super.key, this.dispatch});

  /// The draft to change; null for a new dispatch.
  final DispatchView? dispatch;

  @override
  ConsumerState<DispatchEditorScreen> createState() => _DispatchEditorScreenState();
}

class _DispatchEditorScreenState extends ConsumerState<DispatchEditorScreen> {
  late final DispatchView? _draft = widget.dispatch;
  late String? _customerId = _draft?.customer?.id;
  late String? _customerName = _draft?.customer?.name;
  late String? _godownId = _draft?.godownId;
  late LocalDate? _date = LocalDate.tryParse(_draft?.dispatchDate);
  late final _vehicle = TextEditingController(text: _draft?.vehicleNumber ?? '');
  late final _driver = TextEditingController(text: _draft?.driverName ?? '');
  late final _driverPhone = TextEditingController(text: _draft?.driverPhone ?? '');
  late final _transport = TextEditingController(text: _draft?.transportReference ?? '');
  late final _note = TextEditingController(text: _draft?.note ?? '');
  late final List<_Line> _lines = [
    for (final l in _draft?.lines ?? const <DispatchLineView>[])
      _Line(
        productId: l.productId ?? '',
        name: l.productName ?? l.sku ?? '',
        sku: l.sku,
        baseUnit: l.baseUnit ?? '',
        orderLineId: l.orderLineId,
        unit: l.orderLineId != null || l.unit != l.baseUnit ? l.unit : null,
        quantity: l.quantity.toDecimalOrNull()?.toString() ?? '',
      ),
  ];
  final _key = CommandKey();

  bool _busy = false;
  String? _error;
  String? _customerError;
  String? _godownError;
  String? _linesError;

  bool get _editing => _draft != null;
  bool get _ofOrder => _draft?.orderId != null;

  @override
  void dispose() {
    for (final c in [_vehicle, _driver, _driverPhone, _transport, _note]) {
      c.dispose();
    }
    for (final l in _lines) {
      l.quantity.dispose();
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
    if (_lines.length >= maxDispatchLines) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.stockTooManyLines(maxDispatchLines))));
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
        _Line(productId: product.id!, name: product.name ?? '', sku: product.sku, baseUnit: product.baseUnit ?? ''),
      );
      _linesError = null;
    });
  }

  Future<void> _pickDate() async {
    final start = _date ?? LocalDate.fromDateTime(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(start.year, start.month, start.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(start.year + 2, 12, 31),
    );
    if (picked != null && mounted) setState(() => _date = LocalDate.fromDateTime(picked));
  }

  String? _text(TextEditingController controller) {
    final text = controller.text.trim();
    return text.isEmpty ? null : text;
  }

  /// The lines to send, or null after marking what is missing.
  List<DispatchLineDraft>? _validate(AppLocalizations l10n) {
    _customerError = !_ofOrder && _customerId == null ? l10n.orderCustomerRequired : null;
    _godownError = !_ofOrder && _godownId == null ? l10n.stockGodownRequired : null;
    _linesError = _lines.isEmpty ? l10n.stockLinesRequired : null;
    var ok = _customerError == null && _godownError == null && _linesError == null;
    final result = <DispatchLineDraft>[];
    for (final line in _lines) {
      final quantity = Quantity.tryParse(line.quantity.text);
      line.error = quantity == null ? l10n.stockQuantityInvalid : null;
      if (quantity == null) {
        ok = false;
        continue;
      }
      result.add(
        line.ofOrder
            ? DispatchLineDraft.ofOrder(orderLineId: line.orderLineId!, quantity: quantity)
            : DispatchLineDraft.ofProduct(productId: line.productId, quantity: quantity, unit: line.unit),
      );
    }
    return ok ? result : null;
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    setState(() => _error = null);
    final lines = _validate(l10n);
    setState(() {});
    if (lines == null) return;

    final details = DispatchDetails(
      dispatchDate: _date,
      vehicleNumber: _text(_vehicle),
      driverName: _text(_driver),
      driverPhone: _text(_driverPhone),
      transportReference: _text(_transport),
      note: _text(_note),
    );
    setState(() => _busy = true);
    final repository = ref.read(dispatchRepositoryProvider);
    try {
      if (_editing) {
        await repository.updateDraft(
          _draft!,
          customerId: _customerId,
          godownId: _godownId,
          lines: lines,
          details: details,
          key: _key,
        );
        _key.reset();
        if (mounted) Navigator.of(context).pop(true);
      } else {
        final created = await repository.createDirect(
          customerId: _customerId!,
          godownId: _godownId!,
          lines: lines,
          details: details,
          key: _key,
        );
        _key.reset();
        if (mounted) await noticeIfQueued(ref, context, created.id);
        if (mounted) Navigator.of(context).pop(created.id);
      }
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (_editing && (failure.code == ErrorCodes.versionConflict || failure.code == ErrorCodes.invalidDispatchState)) {
        // Someone else changed or confirmed it meanwhile: show the dispatch as it is now.
        ref.invalidate(dispatchProvider(_draft!.id!));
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
    if (!_ofOrder && _godownId == null && list.length == 1) _godownId = list.single.id;
    const gap = SizedBox(height: 16);

    return Scaffold(
      appBar: AppBar(title: Text(_editing ? l10n.dispatchEditTitle : l10n.dispatchNew)),
      body: switch (godowns) {
        AsyncError(:final error) when !_ofOrder => ErrorView(
          error: error,
          onRetry: () => ref.invalidate(allGodownsProvider),
        ),
        AsyncData() when list.isEmpty && !_ofOrder => EmptyView(
          message: l10n.stockNoGodowns,
          icon: Icons.warehouse_outlined,
        ),
        AsyncLoading() when !_ofOrder => const LoadingView(),
        _ => ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              _ofOrder ? l10n.dispatchOrderEditHelp : l10n.dispatchDirectHelp,
              style: Theme.of(context).textTheme.bodySmall,
            ),
            gap,
            if (_ofOrder) ...[
              DetailRow(l10n.orderCustomer, Text(_customerName ?? '')),
              DetailRow(l10n.orderGodown, Text(_draft?.godownName ?? '')),
              if (_draft?.orderNumber != null) Text(l10n.dispatchForOrder(_draft!.orderNumber!)),
            ] else ...[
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
            ],
            SectionHeader(l10n.stockProducts),
            for (final line in _lines)
              _LineCard(
                key: ObjectKey(line),
                line: line,
                enabled: !_busy,
                canRemove: _lines.length > 1 || !_ofOrder,
                onChanged: () => setState(() {}),
                onRemove: () => setState(() {
                  _lines.remove(line);
                  line.quantity.dispose();
                }),
              ),
            if (_linesError != null)
              Padding(
                padding: const EdgeInsets.only(bottom: 8),
                child: Text(_linesError!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
              ),
            if (!_ofOrder)
              Align(
                alignment: Alignment.centerLeft,
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : _addProduct,
                  icon: const Icon(Icons.add),
                  label: Text(l10n.stockAddProduct),
                ),
              ),
            SectionHeader(l10n.dispatchTransport),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.dispatchDate),
              subtitle: Text(_date?.format(locale) ?? l10n.dispatchDateDefault),
              onTap: _busy ? null : _pickDate,
              trailing: _date == null
                  ? const Icon(Icons.calendar_today_outlined)
                  : IconButton(icon: const Icon(Icons.clear), onPressed: () => setState(() => _date = null)),
            ),
            TextField(
              controller: _vehicle,
              enabled: !_busy,
              maxLength: 32,
              textCapitalization: TextCapitalization.characters,
              decoration: InputDecoration(labelText: l10n.dispatchVehicle),
            ),
            TextField(
              controller: _driver,
              enabled: !_busy,
              maxLength: 100,
              textCapitalization: TextCapitalization.words,
              decoration: InputDecoration(labelText: l10n.dispatchDriver),
            ),
            TextField(
              controller: _driverPhone,
              enabled: !_busy,
              maxLength: 20,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(labelText: l10n.dispatchDriverPhone),
            ),
            TextField(
              controller: _transport,
              enabled: !_busy,
              maxLength: 100,
              decoration: InputDecoration(labelText: l10n.dispatchTransportReference),
            ),
            TextField(
              controller: _note,
              enabled: !_busy,
              maxLength: 500,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(labelText: l10n.stockNote),
            ),
            if (_error != null) ...[gap, Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error))],
            gap,
            BusyButton(busy: _busy, onPressed: _submit, label: l10n.orderSaveDraft),
          ],
        ),
      },
    );
  }
}

class _LineCard extends ConsumerWidget {
  const _LineCard({
    super.key,
    required this.line,
    required this.enabled,
    required this.canRemove,
    required this.onChanged,
    required this.onRemove,
  });

  final _Line line;
  final bool enabled;
  final bool canRemove;
  final VoidCallback onChanged;
  final VoidCallback onRemove;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final baseUnit = line.baseUnit;
    // An order line keeps the order's unit; a product counts in any of its units.
    final conversions = line.ofOrder || line.productId.isEmpty
        ? const <ConversionView>[]
        : ref.watch(productProvider(line.productId)).value?.conversions ?? const <ConversionView>[];
    final units = line.ofOrder
        ? [line.unit ?? baseUnit]
        : {baseUnit, for (final c in conversions) ?c.unit, ?line.unit}.toList();
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 4, 4, 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const SizedBox(height: 8),
                      Text(line.name, style: Theme.of(context).textTheme.titleMedium),
                      if (line.sku != null) Text(line.sku!, style: Theme.of(context).textTheme.bodySmall),
                    ],
                  ),
                ),
                if (canRemove)
                  IconButton(
                    icon: const Icon(Icons.delete_outline),
                    tooltip: l10n.stockRemoveLine,
                    onPressed: enabled ? onRemove : null,
                  ),
              ],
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
                      onChanged: enabled && !line.ofOrder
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
