import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/customer_summary.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../data/master_data_repository.dart';
import 'common.dart';
import 'customer_detail_screen.dart';
import 'customer_form_screen.dart';
import 'master_summary.dart';

/// Search customers by username, name, phone or alias. Members with
/// `CUSTOMER_MANAGE` add them; tapping one opens its detail.
class CustomersScreen extends ConsumerStatefulWidget {
  const CustomersScreen({super.key});

  @override
  ConsumerState<CustomersScreen> createState() => _CustomersScreenState();
}

class _CustomersScreenState extends ConsumerState<CustomersScreen> {
  var _list = GlobalKey<PagedListViewState<CustomerSummary>>();
  String _query = '';

  /// Keeps the search field (and its keyboard) while the list reloads.
  final _searchKey = GlobalKey();

  Future<void> _open(CustomerSummary customer) async {
    await pushPage<void>(context, CustomerDetailScreen(customerId: customer.id!));
    await _list.currentState?.refresh();
  }

  Future<void> _add() async {
    final created = await pushPage<Object>(context, const CustomerFormScreen());
    if (created != null) await _list.currentState?.refresh();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(masterDataRepositoryProvider);
    final query = _query;
    return DesignScaffold(
      body: PagedListView<CustomerSummary>(
        key: _list,
        loader: (next) => repository.customers(next, query: query),
        emptyMessage: l10n.customersEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: AppFeature.customers.label(l10n),
          subtitle: l10n.customersListSubtitle,
          showPeriod: false,
          summary: masterSummaryCards(context, ref, MasterCards.customers),
          search: DesignSearchField(
            key: _searchKey,
            hint: l10n.customersSearchHint,
            initial: query,
            onChanged: (q) => setState(() {
              _query = q;
              _list = GlobalKey();
            }),
          ),
        ),
        itemBuilder: (context, customer) => CustomerTile(customer: customer, onTap: () => _open(customer)),
      ),
      floatingActionButton: holds(ref, 'CUSTOMER_MANAGE')
          ? FloatingActionButton.extended(onPressed: _add, icon: const Icon(Icons.add), label: Text(l10n.customerAdd))
          : null,
    );
  }
}

/// One customer in a list or picker: name, username, contact and phone, and
/// the aliases a search matched.
class CustomerTile extends StatelessWidget {
  const CustomerTile({super.key, required this.customer, this.onTap});

  final CustomerSummary customer;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final details = [
      '@${customer.username ?? ''}', // l10n-ignore
      customer.contactPerson,
      customer.phone,
    ].whereType<String>().where((s) => s.isNotEmpty).join(' · ');
    final aliases = customer.matchedAliases ?? const <String>[];
    return DashboardRow(
      onTap: onTap,
      icon: Icons.storefront,
      accent: BrandAccent.purple,
      title: customer.name ?? '',
      subtitle: details,
      badge: aliases.isEmpty
          ? null
          : Text(
              l10n.mdMatched(aliases.join(', ')),
              style: Theme.of(context).textTheme.bodySmall?.copyWith(fontStyle: FontStyle.italic),
            ),
    );
  }
}

/// Lets the user search for and choose a customer; null when dismissed.
Future<CustomerSummary?> showCustomerPicker(BuildContext context) => showModalBottomSheet<CustomerSummary>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (context) => const _CustomerPicker(),
);

class _CustomerPicker extends ConsumerStatefulWidget {
  const _CustomerPicker();

  @override
  ConsumerState<_CustomerPicker> createState() => _CustomerPickerState();
}

class _CustomerPickerState extends ConsumerState<_CustomerPicker> {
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
            title: Text(l10n.customerPickerTitle, style: Theme.of(context).textTheme.titleLarge),
            trailing: IconButton(
              icon: const Icon(Icons.close),
              tooltip: l10n.commonClose,
              onPressed: () => Navigator.of(context).pop(),
            ),
          ),
          SearchBox(hint: l10n.customersSearchHint, onChanged: (q) => setState(() => _query = q)),
          Expanded(
            child: PagedListView<CustomerSummary>(
              key: ValueKey(query),
              loader: (next) => repository.customers(next, query: query),
              emptyMessage: l10n.customersEmpty,
              separated: false,
              padding: const EdgeInsets.fromLTRB(16, 4, 16, 16),
              itemBuilder: (context, customer) =>
                  CustomerTile(customer: customer, onTap: () => Navigator.of(context).pop(customer)),
            ),
          ),
        ],
      ),
    );
  }
}
