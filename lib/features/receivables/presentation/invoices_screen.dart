import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/invoice_summary.dart';
import '../../../core/api/generated/models/invoice_view.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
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
    final body = Column(
      children: [
        SearchBox(hint: l10n.invoicesSearchHint, onChanged: (q) => setState(() => _query = q)),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          padding: const EdgeInsets.symmetric(horizontal: 12),
          child: Row(
            children: [
              for (final f in _Filter.values)
                Padding(
                  padding: const EdgeInsets.only(right: 8),
                  child: ChoiceChip(
                    label: Text(_label(l10n, f)),
                    selected: _filter == f,
                    onSelected: (_) => setState(() => _filter = f),
                  ),
                ),
            ],
          ),
        ),
        const Divider(height: 1),
        Expanded(
          child: PagedListView<InvoiceSummary>(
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
            itemBuilder: (context, invoice) => InvoiceTile(invoice: invoice, onTap: () => _open(invoice.id!)),
          ),
        ),
      ],
    );
    final fab = holds(ref, 'INVOICE_MANAGE')
        ? FloatingActionButton.extended(onPressed: _issue, icon: const Icon(Icons.add), label: Text(l10n.invoiceNew))
        : null;
    return Scaffold(
      appBar: widget.customerName == null ? null : AppBar(title: Text(widget.customerName!)),
      body: body,
      floatingActionButton: fab,
    );
  }
}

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
    return ListTile(
      onTap: onTap,
      leading: const Icon(Icons.request_quote_outlined),
      title: Text(invoice.customer?.name ?? ''),
      subtitle: Text(
        [
          invoiceTitle(l10n, invoice.number, invoice.kind?.json),
          if (date != null) date.format(locale),
          if (due != null && invoice.status?.json == InvoiceStatus.open) l10n.invoiceDue(due.format(locale)),
        ].join(' · '),
      ),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          // Nothing is owed while prices are missing.
          if (!pricePending)
            MoneyText(
              invoice.status?.json == InvoiceStatus.settled ? invoice.totalAmount ?? 0 : outstanding,
              style: Theme.of(context).textTheme.titleSmall,
            ),
          StatusChip(label: state, tone: tone),
        ],
      ),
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
