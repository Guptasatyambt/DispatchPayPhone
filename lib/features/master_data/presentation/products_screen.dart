import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/product_summary.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../data/master_data_repository.dart';
import '../data/units.dart';
import 'common.dart';
import 'product_detail_screen.dart';
import 'product_form_screen.dart';

/// Search products by SKU, name or alias. Members with `PRODUCT_MANAGE` add
/// them; tapping one opens its detail.
class ProductsScreen extends ConsumerStatefulWidget {
  const ProductsScreen({super.key});

  @override
  ConsumerState<ProductsScreen> createState() => _ProductsScreenState();
}

class _ProductsScreenState extends ConsumerState<ProductsScreen> {
  var _list = GlobalKey<PagedListViewState<ProductSummary>>();
  String _query = '';
  bool _includeInactive = false;

  void _filter({String? query, bool? includeInactive}) => setState(() {
    _query = query ?? _query;
    _includeInactive = includeInactive ?? _includeInactive;
    _list = GlobalKey(); // a new list for the new filter
  });

  Future<void> _open(ProductSummary product) async {
    await pushPage<void>(context, ProductDetailScreen(productId: product.id!));
    await _list.currentState?.refresh();
  }

  Future<void> _add() async {
    final created = await pushPage<Object>(context, const ProductFormScreen());
    if (created != null) await _list.currentState?.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(masterDataRepositoryProvider);
    final query = _query;
    final includeInactive = _includeInactive;
    return Scaffold(
      body: Column(
        children: [
          SearchBox(
            hint: l10n.productsSearchHint,
            onChanged: (q) => _filter(query: q),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Align(
              alignment: AlignmentDirectional.centerStart,
              child: FilterChip(
                label: Text(l10n.productsShowInactive),
                selected: includeInactive,
                onSelected: (value) => _filter(includeInactive: value),
              ),
            ),
          ),
          Expanded(
            child: PagedListView<ProductSummary>(
              key: _list,
              loader: (next) => repository.products(next, query: query, includeInactive: includeInactive),
              emptyMessage: l10n.productsEmpty,
              itemBuilder: (context, product) => ProductTile(product: product, onTap: () => _open(product)),
            ),
          ),
        ],
      ),
      floatingActionButton: holds(ref, 'PRODUCT_MANAGE')
          ? FloatingActionButton.extended(onPressed: _add, icon: const Icon(Icons.add), label: Text(l10n.productAdd))
          : null,
    );
  }
}

/// One product in a list or picker, with what tells similar products apart:
/// SKU, brand, pack size and unit, and the aliases a search matched.
class ProductTile extends StatelessWidget {
  const ProductTile({super.key, required this.product, this.onTap});

  final ProductSummary product;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final inactive = product.status == productInactive;
    final details = [
      product.sku,
      product.brand,
      product.packSize,
      l10n.productPerUnit(product.baseUnit ?? ''),
    ].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    final aliases = product.matchedAliases ?? const [];
    return ListTile(
      onTap: onTap,
      title: Text(product.name ?? ''),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(details),
          if (aliases.isNotEmpty)
            Text(
              l10n.mdMatched(aliases.join(', ')),
              style: theme.textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
            ),
        ],
      ),
      isThreeLine: aliases.isNotEmpty,
      trailing: inactive
          ? StatusChip(label: l10n.productStatusInactive)
          : product.price == null
          ? null
          : MoneyText(product.price!),
    );
  }
}

/// Lets the user pick an active product, searching by SKU, name or alias.
/// Later milestones use it for order, dispatch and stock lines.
/// [includeInactive] also offers deactivated products (stock adjustments may
/// write off what is left of them).
Future<ProductSummary?> showProductPicker(BuildContext context, {bool includeInactive = false}) =>
    showModalBottomSheet<ProductSummary>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _ProductPicker(includeInactive: includeInactive),
    );

class _ProductPicker extends ConsumerStatefulWidget {
  const _ProductPicker({required this.includeInactive});

  final bool includeInactive;

  @override
  ConsumerState<_ProductPicker> createState() => _ProductPickerState();
}

class _ProductPickerState extends ConsumerState<_ProductPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(masterDataRepositoryProvider);
    final query = _query;
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.85,
      child: Column(
        children: [
          ListTile(
            title: Text(l10n.productPickerTitle, style: Theme.of(context).textTheme.titleLarge),
            trailing: IconButton(
              icon: const Icon(Icons.close),
              tooltip: l10n.commonClose,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          SearchBox(hint: l10n.productsSearchHint, onChanged: (q) => setState(() => _query = q)),
          Expanded(
            child: PagedListView<ProductSummary>(
              key: ValueKey(query),
              loader: (next) => repository.products(next, query: query, includeInactive: widget.includeInactive),
              emptyMessage: l10n.productsEmpty,
              itemBuilder: (context, product) =>
                  ProductTile(product: product, onTap: () => Navigator.of(context).pop(product)),
            ),
          ),
        ],
      ),
    );
  }
}
