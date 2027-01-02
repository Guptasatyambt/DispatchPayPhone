import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/product_detail.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../payments/presentation/claims_screen.dart';
import '../data/master_data_repository.dart';
import '../data/units.dart';
import 'batches_screen.dart';
import 'common.dart';
import 'conversions_screen.dart';
import 'product_form_screen.dart';

/// A product with its aliases and unit conversions. Members with
/// `PRODUCT_MANAGE` edit it, add aliases, change conversions and
/// deactivate or reactivate it (products are never deleted).
class ProductDetailScreen extends ConsumerStatefulWidget {
  const ProductDetailScreen({super.key, required this.productId});

  final String productId;

  @override
  ConsumerState<ProductDetailScreen> createState() => _ProductDetailScreenState();
}

class _ProductDetailScreenState extends ConsumerState<ProductDetailScreen> {
  final _statusKey = CommandKey();
  bool _busy = false;

  void _reload() => ref.invalidate(productProvider(widget.productId));

  /// Shows why a command failed; on a version conflict someone else changed
  /// the product first, so the page reloads before the user tries again.
  void _failed(Object error) {
    if (!mounted) return;
    final failure = AppFailure.from(error);
    showFailureSnackBar(context, failure);
    if (failure.code == ErrorCodes.versionConflict || failure.code == ErrorCodes.notFound) _reload();
  }

  Future<void> _edit(ProductDetail product) async {
    final saved = await pushPage<ProductDetail>(context, ProductFormScreen(existing: product));
    if (saved != null) _reload();
  }

  Future<void> _editConversions(ProductDetail product) async {
    final saved = await pushPage<ProductDetail>(context, ConversionsScreen(product: product));
    if (saved != null) _reload();
  }

  Future<void> _addAlias(ProductDetail product) async {
    final l10n = context.l10n;
    final repository = ref.read(masterDataRepositoryProvider);
    final key = CommandKey();
    final added = await showTextEntryDialog<ProductDetail>(
      context: context,
      title: l10n.mdAliasAdd,
      label: l10n.mdAliasLabel,
      helper: l10n.mdAliasHelp,
      maxLength: 120,
      field: 'alias',
      submit: (alias) async {
        try {
          return await repository.addProductAlias(product.id!, alias, key);
        } on Object catch (error) {
          if (!outcomeUnknown(error)) key.reset();
          rethrow;
        }
      },
    );
    if (added != null) _reload();
  }

  Future<void> _setStatus(ProductDetail product, String status) async {
    final l10n = context.l10n;
    if (status == productInactive) {
      final confirmed = await showDialog<bool>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.productDeactivate),
          content: Text(l10n.productDeactivateConfirm(product.name ?? '')),
          actions: [
            TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
            FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.productDeactivate)),
          ],
        ),
      );
      if (confirmed != true || !mounted) return;
    }
    setState(() => _busy = true);
    try {
      await ref.read(masterDataRepositoryProvider).updateProduct(product, {'status': status}, _statusKey);
      _statusKey.reset();
      _reload();
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _statusKey.reset();
      _failed(error);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final product = ref.watch(productProvider(widget.productId));
    final canManage = holds(ref, 'PRODUCT_MANAGE');
    final loaded = product.value;
    return Scaffold(
      appBar: AppBar(
        title: Text(loaded?.name ?? ''),
        actions: [
          if (canManage && loaded != null)
            IconButton(icon: const Icon(Icons.edit), tooltip: l10n.mdEdit, onPressed: () => _edit(loaded)),
        ],
      ),
      body: switch (product) {
        AsyncData(:final value) => RefreshIndicator(
          onRefresh: () => ref.refresh(productProvider(widget.productId).future),
          child: _body(value, canManage),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
    );
  }

  Widget _body(ProductDetail product, bool canManage) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final unit = product.baseUnit ?? '';
    final inactive = product.status == productInactive;
    final aliases = product.aliases ?? const [];
    final conversions = product.conversions ?? const [];
    final muted = TextStyle(color: Theme.of(context).colorScheme.outline);
    final price = product.price;
    final cost = product.cost?.buyingPrice;
    final tracked = product.batchTracked ?? false;
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: inactive ? BrandAccent.navy : BrandAccent.blue,
          icon: Icons.inventory_2,
          title: product.name ?? '',
          meta: [product.sku, product.brand, product.packSize].nonNulls.where((s) => s.isNotEmpty).join(' · '),
          value: price == null ? null : MoneyText(price),
          status: StatusChip(
            label: inactive ? l10n.productStatusInactive : l10n.productStatusActive,
            tone: inactive ? StatusTone.neutral : StatusTone.success,
          ),
        ),
        if (hasHighCost(product.warnings)) ...[
          const SizedBox(height: 8),
          InfoBanner(text: l10n.productCostAbovePrice, inset: false),
        ],
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            DetailRow(l10n.productSku, Text(product.sku ?? '')),
            DetailRow(l10n.productBaseUnit, Text(unit)),
            if (product.brand != null) DetailRow(l10n.productBrand, Text(product.brand!)),
            if (product.packSize != null) DetailRow(l10n.productPackSize, Text(product.packSize!)),
            DetailRow(
              l10n.productPricePer(unit),
              price == null ? Text('—', style: muted) : MoneyText(price), // l10n-ignore
            ),
            if (holds(ref, 'PRODUCT_COST_READ'))
              DetailRow(
                l10n.productBuyingPricePer(unit),
                cost == null ? Text('—', style: muted) : MoneyText(cost), // l10n-ignore
              ),
            if (tracked)
              ListTile(
                dense: true,
                leading: Icon(Icons.layers_outlined, color: BrandAccent.blue.of(context)),
                title: Text(l10n.batchesTitle),
                subtitle: Text(l10n.batchesOpenHelp),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => pushPage<void>(context, BatchesScreen(product: product)),
              ),
          ],
        ),
        DetailSection(
          title: l10n.productUnits,
          trailing: canManage ? TextButton(onPressed: () => _editConversions(product), child: Text(l10n.mdEdit)) : null,
          children: [
            if (conversions.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Text(l10n.conversionsEmpty(unit), style: muted),
              ),
            for (final conversion in conversions)
              ListTile(
                dense: true,
                leading: Icon(Icons.swap_horiz, color: BrandAccent.blue.of(context)),
                title: Text(
                  l10n.productConversionLine(
                    conversion.unit ?? '',
                    Quantity.formatWithUnit((conversion.factor ?? '0').toDecimal(), unit, locale: locale),
                  ),
                ),
              ),
          ],
        ),
        DetailSection(
          title: l10n.mdAliases,
          trailing: canManage ? TextButton(onPressed: () => _addAlias(product), child: Text(l10n.mdAliasAdd)) : null,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: aliases.isEmpty
                  ? Text(l10n.mdAliasesEmpty, style: muted)
                  : Wrap(
                      spacing: 8,
                      runSpacing: 4,
                      children: [for (final alias in aliases) Chip(label: Text(alias.alias ?? ''))],
                    ),
            ),
          ],
        ),
        if (canManage) ...[
          const SizedBox(height: 24),
          inactive
              ? FilledButton.tonal(
                  onPressed: _busy ? null : () => _setStatus(product, productActive),
                  child: Text(l10n.productActivate),
                )
              : OutlinedButton(
                  onPressed: _busy ? null : () => _setStatus(product, productInactive),
                  child: Text(l10n.productDeactivate),
                ),
        ],
        if (product.id != null) AuditTimeline(resourceId: product.id!, title: product.name ?? ''),
      ],
    );
  }
}
