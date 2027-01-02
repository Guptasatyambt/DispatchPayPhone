import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/create_product_request.dart';
import '../../../core/api/generated/models/product_detail.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/design.dart';
import '../data/master_data_repository.dart';
import '../data/units.dart';
import 'common.dart';

/// Adds a product, or edits one ([existing]). The base unit is chosen once:
/// the backend never changes it, so stock history keeps its meaning.
/// Pops with the saved [ProductDetail].
class ProductFormScreen extends ConsumerStatefulWidget {
  const ProductFormScreen({super.key, this.existing, this.initialName});

  final ProductDetail? existing;

  /// For a new one: the name to start from (e.g. what a voice command heard).
  final String? initialName;

  @override
  ConsumerState<ProductFormScreen> createState() => _ProductFormScreenState();
}

class _ProductFormScreenState extends ConsumerState<ProductFormScreen> {
  final _form = GlobalKey<FormState>();
  late final _sku = TextEditingController(text: widget.existing?.sku);
  late final _name = TextEditingController(text: widget.existing?.name ?? widget.initialName);
  late final _brand = TextEditingController(text: widget.existing?.brand);
  late final _packSize = TextEditingController(text: widget.existing?.packSize);
  late final _price = TextEditingController(
    text: widget.existing?.price == null ? '' : Money.toInputText(widget.existing!.price!),
  );
  late final _cost = TextEditingController(
    text: switch (widget.existing?.cost?.buyingPrice) {
      final paise? => Money.toInputText(paise),
      null => '',
    },
  );
  late bool _batchTracked = widget.existing?.batchTracked ?? false;
  late String? _unit = widget.existing?.baseUnit;
  final _key = CommandKey();
  bool _busy = false;
  Map<String, String> _fieldErrors = const {};
  String? _error;

  bool get _editing => widget.existing != null;

  @override
  void dispose() {
    for (final c in [_sku, _name, _brand, _packSize, _price, _cost]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _optional(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();

  Future<void> _save(bool seesCost) async {
    setState(() {
      _fieldErrors = const {};
      _error = null;
    });
    if (!_form.currentState!.validate()) return;
    final price = _price.text.trim().isEmpty ? null : Money.tryParseRupees(_price.text);
    // Sent only by those who may see it: for others it would be refused.
    final cost = !seesCost || _cost.text.trim().isEmpty ? null : Money.tryParseRupees(_cost.text);
    final repository = ref.read(masterDataRepositoryProvider);
    setState(() => _busy = true);
    var changes = const <String, Object?>{};
    try {
      final ProductDetail saved;
      final existing = widget.existing;
      if (existing == null) {
        saved = await repository.createProduct(
          CreateProductRequest(
            sku: _sku.text.trim(),
            name: _name.text.trim(),
            baseUnit: _unit!,
            brand: _optional(_brand),
            packSize: _optional(_packSize),
            price: price,
            buyingPrice: cost,
            batchTracked: _batchTracked,
          ),
          _key,
        );
      } else {
        changes = patchOf(
          {
            'sku': existing.sku,
            'name': existing.name,
            'brand': existing.brand,
            'packSize': existing.packSize,
            'price': existing.price,
            if (seesCost) 'buyingPrice': existing.cost?.buyingPrice,
            'batchTracked': existing.batchTracked ?? false,
          },
          {
            'sku': _sku.text.trim(),
            'name': _name.text.trim(),
            'brand': _optional(_brand),
            'packSize': _optional(_packSize),
            'price': price,
            if (seesCost) 'buyingPrice': cost,
            'batchTracked': _batchTracked,
          },
        );
        saved = changes.isEmpty ? existing : await repository.updateProduct(existing, changes, _key);
      }
      if (!mounted) return;
      if (hasHighCost(saved.warnings)) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(context.l10n.productCostAbovePrice)));
      }
      Navigator.of(context).pop(saved);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      // Tracking can only change while the product has no stock anywhere.
      final hasStock =
          failure.code == ErrorCodes.conflict &&
          changes.containsKey('batchTracked') &&
          failure.fieldMessages.keys.every((f) => f == 'batchTracked');
      setState(() {
        _fieldErrors = hasStock ? {'batchTracked': context.l10n.productBatchTrackedHasStock} : failure.fieldMessages;
        _error = _fieldErrors.isEmpty ? errorText(context.l10n, failure) : null;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  InputDecoration _decoration(String label, String field, {String? helper, String? prefix}) => InputDecoration(
    labelText: label,
    helperText: helper,
    helperMaxLines: 3,
    prefixText: prefix,
    errorText: _fieldErrors[field],
    errorMaxLines: 3,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final error = _error;
    final seesCost = holds(ref, 'PRODUCT_COST_READ');
    final trackingError = _fieldErrors['batchTracked'];
    return FormPage(
      error: error,
      title: _editing ? l10n.productEdit : l10n.productAdd,
      submit: BusyButton(busy: _busy, onPressed: () => _save(seesCost), label: l10n.commonSave),
      body: Form(
        key: _form,
        child: ListView(
          padding: designPagePadding,
          children: [
            FormSection(
              children: [
                TextFormField(
                  controller: _sku,
                  enabled: !_busy,
                  maxLength: 64,
                  autocorrect: false,
                  decoration: _decoration(l10n.productSku, 'sku'),
                  validator: (v) => skuPattern.hasMatch(v?.trim() ?? '') ? null : l10n.productSkuInvalid,
                ),
                TextFormField(
                  controller: _name,
                  enabled: !_busy,
                  maxLength: 200,
                  textCapitalization: TextCapitalization.words,
                  decoration: _decoration(l10n.productName, 'name'),
                  validator: (v) => (v?.trim().isEmpty ?? true) ? l10n.mdRequired : null,
                ),
                DropdownButtonFormField<String>(
                  initialValue: _unit,
                  items: [for (final unit in productUnits) DropdownMenuItem(value: unit, child: Text(unit))],
                  onChanged: _editing || _busy ? null : (unit) => setState(() => _unit = unit),
                  decoration: _decoration(
                    l10n.productBaseUnit,
                    'baseUnit',
                    helper: _editing ? l10n.productBaseUnitFixed : l10n.productBaseUnitHelp,
                  ),
                  validator: (v) => v == null ? l10n.mdRequired : null,
                ),
              ],
            ),
            FormSection(
              children: [
                TextFormField(
                  controller: _brand,
                  enabled: !_busy,
                  maxLength: 120,
                  textCapitalization: TextCapitalization.words,
                  decoration: _decoration(l10n.productBrand, 'brand'),
                ),
                TextFormField(
                  controller: _packSize,
                  enabled: !_busy,
                  maxLength: 60,
                  decoration: _decoration(l10n.productPackSize, 'packSize', helper: l10n.productPackSizeHelp),
                ),
                TextFormField(
                  controller: _price,
                  enabled: !_busy,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: _decoration(
                    _unit == null ? l10n.productPrice : l10n.productPricePer(_unit!),
                    'price',
                    prefix: '₹ ', // l10n-ignore
                  ),
                  validator: (v) =>
                      (v?.trim().isEmpty ?? true) || Money.tryParseRupees(v!) != null ? null : l10n.mdAmountInvalid,
                ),
                if (seesCost)
                  TextFormField(
                    controller: _cost,
                    enabled: !_busy,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: _decoration(
                      _unit == null ? l10n.productBuyingPrice : l10n.productBuyingPricePer(_unit!),
                      'buyingPrice',
                      helper: l10n.productBuyingPriceHelp,
                      prefix: '₹ ', // l10n-ignore
                    ),
                    validator: (v) =>
                        (v?.trim().isEmpty ?? true) || Money.tryParseRupees(v!) != null ? null : l10n.mdAmountInvalid,
                  ),
              ],
            ),
            FormSection(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  value: _batchTracked,
                  onChanged: _busy
                      ? null
                      : (v) => setState(() {
                          _batchTracked = v;
                          _fieldErrors = {..._fieldErrors}..remove('batchTracked');
                        }),
                  title: Text(l10n.productBatchTracked),
                  subtitle: Text(
                    trackingError ?? l10n.productBatchTrackedHelp,
                    style: trackingError == null ? null : TextStyle(color: Theme.of(context).colorScheme.error),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
