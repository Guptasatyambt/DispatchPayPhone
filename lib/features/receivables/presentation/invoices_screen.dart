import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/invoice_summary.dart';
import '../../../core/api/generated/models/invoice_view.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../orders/presentation/sales_summary.dart';
import '../data/receivables_repository.dart';
import 'invoice_detail_screen.dart';
import 'issue_invoice_screen.dart';
import 'receivable_texts.dart';

/// Invoices, newest first: open ones by default, with filters for overdue,
/// flagged for review, waiting for prices and settled, and a search by
/// number. Members who manage invoices issue new ones here. With a customer
/// it shows that customer's invoices only, as a page of its own.
class InvoicesScreen extends ConsumerStatefulWidget {
  const InvoicesScreen({super.key, this.customerId, this.customerName});

  final String? customerId;
  final String? customerName;

  @override
  ConsumerState<InvoicesScreen> createState() => _InvoicesScreenState();
}

enum _Filter { open, overdue, review, pricePending, settled, all }

class _InvoicesScreenState extends ConsumerState<InvoicesScreen> {
  String _query = '';
  _Filter _filter = _Filter.open;
  int _generation = 0;

  /// Keeps the search field (and its keyboard) while the list reloads.
  final _searchKey = GlobalKey();

  String _label(AppLocalizations l10n, _Filter filter) => switch (filter) {
    _Filter.open => l10n.invoicesFilterOpen,
    _Filter.overdue => l10n.invoicesFilterOverdue,
    _Filter.review => l10n.invoicesFilterReview,
    _Filter.pricePending => l10n.invoicesFilterPricePending,
    _Filter.settled => l10n.invoicesFilterSettled,
    _Filter.all => l10n.stockAllTypes,
  };

  Future<void> _open(String id) async {
    await pushPage<void>(context, InvoiceDetailScreen(invoiceId: id));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _issue() async {
    final l10n = context.l10n;
    final issued = await pushPage<InvoiceView>(
      context,
      IssueInvoiceScreen(customerId: widget.customerId, customerName: widget.customerName),
    );
    if (issued == null || !mounted) return;
    setState(() {
      _filter = issued.status?.json == InvoiceStatus.pricePending ? _Filter.pricePending : _Filter.open;
      _generation++;
    });
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.invoiceIssued(issued.number ?? ''))));
    await _open(issued.id!);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(receivablesRepositoryProvider);
    final filter = _filter;
    final query = _query;
    final customerId = widget.customerId;
    final everyone = customerId == null;
    final fab = holds(ref, 'INVOICE_MANAGE')
        ? FloatingActionButton.extended(onPressed: _issue, icon: const Icon(Icons.add), label: Text(l10n.invoiceNew))
        : null;
    return DesignScaffold(
      title: widget.customerName,
      floatingActionButton: fab,
      body: PagedListView<InvoiceSummary>(
        key: ValueKey((filter, query, _generation)),
        loader: (next) => repository.invoices(
          next,
          status: switch (filter) {
            _Filter.open => InvoiceStatus.open,
            _Filter.pricePending => InvoiceStatus.pricePending,
            _Filter.settled => InvoiceStatus.settled,
            _ => null,
          },
          overdue: filter == _Filter.overdue,
          needsReview: filter == _Filter.review ? true : null,
          query: query,
          customerId: customerId,
        ),
        emptyMessage: l10n.invoicesEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: everyone ? AppFeature.invoices.label(l10n) : null,
          subtitle: l10n.invoicesListSubtitle,
          showPeriod: false,
          summary: everyone ? salesSummaryCards(context, ref, SalesCards.invoices) : const [],
          search: DesignSearchField(
            key: _searchKey,
            hint: l10n.invoicesSearchHint,
            initial: query,
            onChanged: (q) => setState(() => _query = q),
          ),
          filters: FilterBar(
            pills: FilterPills<_Filter>(
              options: [
                for (final f in _Filter.values)
                  (
                    value: f,
                    label: _label(l10n, f),
                    accent: switch (f) {
                      _Filter.open => BrandAccent.blue,
                      _Filter.overdue => BrandAccent.red,
                      _Filter.review || _Filter.pricePending => BrandAccent.orange,
                      _Filter.settled => BrandAccent.green,
                      _Filter.all => BrandAccent.navy,
                    },
                    icon: null,
                  ),
              ],
              selected: filter,
              onSelected: (f) => setState(() => _filter = f),
            ),
          ),
        ),
        itemBuilder: (context, invoice) => InvoiceTile(invoice: invoice, onTap: () => _open(invoice.id!)),
      ),
    );
  }
}

/// The accent of an invoice by where it stands.
BrandAccent invoiceAccent(StatusTone tone) => switch (tone) {
  StatusTone.success => BrandAccent.green,
  StatusTone.danger => BrandAccent.red,
  StatusTone.warning => BrandAccent.orange,
  _ => BrandAccent.navy,
};

/// One invoice in a list: customer, number, dates, what is outstanding and its state.
class InvoiceTile extends StatelessWidget {
  const InvoiceTile({super.key, required this.invoice, this.onTap});

  final InvoiceSummary invoice;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = LocalDate.tryParse(invoice.invoiceDate);
    final due = LocalDate.tryParse(invoice.dueDate);
    final (state, tone) = invoiceState(
      l10n,
      status: invoice.status?.json,
      overdue: invoice.overdue,
      reviewStatus: invoice.reviewStatus?.json,
    );
    final outstanding = invoice.outstandingAmount ?? 0;
    final pricePending = invoice.status?.json == InvoiceStatus.pricePending;
    return DashboardRow(
      icon: Icons.description,
      accent: invoiceAccent(tone),
      title: invoice.customer?.name ?? '',
      subtitle: [
        invoiceTitle(l10n, invoice.number, invoice.kind?.json),
        if (date != null) date.format(locale),
        if (due != null && invoice.status?.json == InvoiceStatus.open) l10n.invoiceDue(due.format(locale)),
      ].join(' · '),
      badge: StatusChip(label: state, tone: tone),
      // Nothing is owed while prices are missing.
      trailing: pricePending
          ? null
          : RowAmount(invoice.status?.json == InvoiceStatus.settled ? invoice.totalAmount ?? 0 : outstanding),
      onTap: onTap,
    );
  }
}

/// Picks one of a customer's open invoices.
Future<InvoiceSummary?> showInvoicePicker(BuildContext context, {required String customerId}) =>
    showModalBottomSheet<InvoiceSummary>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => _InvoicePicker(customerId: customerId),
    );

class _InvoicePicker extends ConsumerStatefulWidget {
  const _InvoicePicker({required this.customerId});

  final String customerId;

  @override
  ConsumerState<_InvoicePicker> createState() => _InvoicePickerState();
}

class _InvoicePickerState extends ConsumerState<_InvoicePicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final repository = ref.read(receivablesRepositoryProvider);
    final query = _query;
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.8,
      child: Column(
        children: [
          ListTile(title: Text(l10n.invoiceChoose, style: Theme.of(context).textTheme.titleMedium)),
          SearchBox(hint: l10n.invoicesSearchHint, onChanged: (q) => setState(() => _query = q)),
          Expanded(
            child: PagedListView<InvoiceSummary>(
              key: ValueKey(query),
              loader: (next) =>
                  repository.invoices(next, status: InvoiceStatus.open, query: query, customerId: widget.customerId),
              emptyMessage: l10n.invoicesNoneToPick,
              itemBuilder: (context, invoice) => ListTile(
                leading: const Icon(Icons.request_quote_outlined),
                title: Text(invoiceTitle(l10n, invoice.number, invoice.kind?.json)),
                subtitle: Text(LocalDate.tryParse(invoice.invoiceDate)?.format(locale) ?? ''),
                trailing: Text(
                  l10n.invoiceOutstandingShort(Money.format(invoice.outstandingAmount ?? 0, locale: locale)),
                ),
                onTap: () => Navigator.of(context).pop(invoice),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
