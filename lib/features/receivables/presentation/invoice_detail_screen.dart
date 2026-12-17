import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/credit_ref.dart';
import '../../../core/api/generated/models/dispatch_link_view.dart';
import '../../../core/api/generated/models/invoice_charge_view.dart';
import '../../../core/api/generated/models/invoice_line_view.dart';
import '../../../core/api/generated/models/invoice_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/value_text.dart';
import '../../allocations/presentation/allocations_screen.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../dispatches/presentation/dispatch_detail_screen.dart';
import '../../master_data/presentation/common.dart';
import '../../notifications/data/notifications_repository.dart';
import '../data/receivables_repository.dart';
import 'credit_detail_screen.dart';
import 'credit_editor_screen.dart';
import 'price_invoice_screen.dart';
import 'receivable_texts.dart';
import 'statement_screen.dart';

/// One invoice: amounts, what was credited and adjusted, what is
/// outstanding, linked dispatches and credits. A review flag raised by a
/// reversed dispatch is cleared here; credit notes and adjustments start here.
class InvoiceDetailScreen extends ConsumerStatefulWidget {
  const InvoiceDetailScreen({super.key, required this.invoiceId});

  final String invoiceId;

  @override
  ConsumerState<InvoiceDetailScreen> createState() => _InvoiceDetailScreenState();
}

class _InvoiceDetailScreenState extends ConsumerState<InvoiceDetailScreen> {
  final _reviewKey = CommandKey();
  bool _busy = false;

  void _reload() => ref.invalidate(invoiceProvider(widget.invoiceId));

  Future<void> _resolveReview(InvoiceView invoice) async {
    final l10n = context.l10n;
    final note = await showDialog<String>(context: context, builder: (context) => const _ReviewDialog());
    if (note == null || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(receivablesRepositoryProvider).resolveReview(invoice, note, _reviewKey);
      _reviewKey.reset();
      _reload();
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.invoiceReviewed)));
      }
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _reviewKey.reset();
      if (mounted) {
        setState(() => _busy = false);
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(failureMessage(l10n, AppFailure.from(error))),
            actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _newCredit(InvoiceView invoice, CreditKind kind) async {
    final l10n = context.l10n;
    final created = await pushPage<CreditCreated>(
      context,
      CreditEditorScreen(
        kind: kind,
        customerId: invoice.customer?.id,
        customerName: invoice.customer?.name,
        invoiceId: invoice.id,
        invoiceLabel: invoiceTitle(l10n, invoice.number, invoice.kind?.json),
      ),
    );
    if (created == null || !mounted) return;
    _reload();
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.creditCreated(created.number))));
    await pushPage<void>(context, CreditDetailScreen(kind: kind, creditId: created.id));
    if (mounted) _reload();
  }

  Future<void> _addPrices(InvoiceView invoice) async {
    final l10n = context.l10n;
    final priced = await pushPage<InvoiceView>(context, PriceInvoiceScreen(invoice: invoice));
    if (priced == null || !mounted) return;
    _reload();
    // Pricing resolves the invoice's price notifications.
    ref.invalidate(unreadNotificationsProvider);
    final owed = priced.status?.json != InvoiceStatus.pricePending;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(owed ? l10n.invoiceNowOwed(priced.number ?? '') : l10n.invoicePricesSaved)),
      );
  }

  Future<void> _openCredit(CreditRef credit) async {
    final kind = CreditKind.fromJson(credit.kind);
    if (kind == null || credit.id == null) return;
    await pushPage<void>(context, CreditDetailScreen(kind: kind, creditId: credit.id!));
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final invoice = ref.watch(invoiceProvider(widget.invoiceId));
    final value = invoice.value;
    final customer = value?.customer;
    return Scaffold(
      appBar: AppBar(
        title: Text(value == null ? '' : invoiceTitle(l10n, value.number, value.kind?.json)),
        actions: [
          if (customer?.id != null)
            IconButton(
              icon: const Icon(Icons.receipt_long_outlined),
              tooltip: l10n.statementTitle,
              onPressed: () => pushPage<void>(
                context,
                StatementScreen(customerId: customer!.id!, customerName: customer.name ?? ''),
              ),
            ),
        ],
      ),
      body: switch (invoice) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(invoiceProvider(widget.invoiceId).future),
          child: _InvoiceBody(
            invoice: value,
            onResolveReview: holds(ref, 'INVOICE_MANAGE') && !_busy ? () => _resolveReview(value) : null,
            onAddPrices: holds(ref, 'INVOICE_MANAGE') && !_busy ? () => _addPrices(value) : null,
            onOpenDispatch: holds(ref, 'DISPATCH_READ')
                ? (id) => pushPage<void>(context, DispatchDetailScreen(dispatchId: id))
                : null,
            onOpenCredit: _openCredit,
            onOpenPayments: holds(ref, 'PAYMENT_READ')
                ? () => pushPage<void>(
                    context,
                    AllocationsScreen(
                      invoiceId: value.id,
                      title: invoiceTitle(context.l10n, value.number, value.kind?.json),
                    ),
                  )
                : null,
          ),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: switch (invoice) {
        AsyncData(:final value) when value.status?.json == InvoiceStatus.open && holds(ref, 'RECEIVABLE_ADJUST') =>
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
              child: Wrap(
                alignment: WrapAlignment.end,
                spacing: 8,
                children: [
                  OutlinedButton(
                    onPressed: _busy ? null : () => _newCredit(value, CreditKind.adjustment),
                    child: Text(l10n.adjustmentNew),
                  ),
                  FilledButton(
                    onPressed: _busy ? null : () => _newCredit(value, CreditKind.creditNote),
                    child: Text(l10n.creditNoteNew),
                  ),
                ],
              ),
            ),
          ),
        _ => null,
      },
    );
  }
}

class _InvoiceBody extends StatelessWidget {
  const _InvoiceBody({
    required this.invoice,
    required this.onOpenCredit,
    this.onResolveReview,
    this.onAddPrices,
    this.onOpenDispatch,
    this.onOpenPayments,
  });

  final InvoiceView invoice;
  final VoidCallback? onResolveReview;

  /// Opens the pricing of an invoice waiting for prices.
  final VoidCallback? onAddPrices;
  final ValueChanged<String>? onOpenDispatch;
  final ValueChanged<CreditRef> onOpenCredit;

  /// Lists the money and credit notes on account applied to this invoice.
  final VoidCallback? onOpenPayments;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = invoiceState(
      l10n,
      status: invoice.status?.json,
      overdue: invoice.overdue,
      reviewStatus: invoice.reviewStatus?.json,
    );
    final date = LocalDate.tryParse(invoice.invoiceDate);
    final due = LocalDate.tryParse(invoice.dueDate);
    final needsReview = invoice.reviewStatus?.json == ReviewStatus.needsReview;
    final pricePending = invoice.status?.json == InvoiceStatus.pricePending;
    final lines = invoice.lines ?? const <InvoiceLineView>[];
    final bold = theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold);
    String day(DateTime at) => LocalDate.fromDateTime(at.toLocal()).format(locale);

    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        ListTile(
          title: Text(invoice.customer?.name ?? '', style: theme.textTheme.titleLarge),
          subtitle: invoice.source == null ? null : Text(invoiceSourceLabel(l10n, invoice.source?.json)),
          trailing: StatusChip(label: state, tone: tone),
        ),
        if (pricePending)
          Card(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            color: theme.colorScheme.tertiaryContainer,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(l10n.invoicePricePendingTitle, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(l10n.invoicePricePendingBody(invoice.unpricedLines ?? 0), style: theme.textTheme.bodySmall),
                  if (onAddPrices != null)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(onPressed: onAddPrices, child: Text(l10n.invoiceAddPrices)),
                    ),
                ],
              ),
            ),
          ),
        if (needsReview)
          Card(
            margin: const EdgeInsets.fromLTRB(16, 0, 16, 8),
            color: theme.colorScheme.tertiaryContainer,
            child: Padding(
              padding: const EdgeInsets.fromLTRB(16, 12, 8, 4),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  if (invoice.reviewNote != null) Text(invoice.reviewNote!, style: theme.textTheme.titleSmall),
                  const SizedBox(height: 4),
                  Text(l10n.invoiceReviewHelp, style: theme.textTheme.bodySmall),
                  if (onResolveReview != null)
                    Align(
                      alignment: Alignment.centerRight,
                      child: TextButton(onPressed: onResolveReview, child: Text(l10n.invoiceReviewResolve)),
                    ),
                ],
              ),
            ),
          )
        else if (invoice.reviewNote != null)
          DetailRow(l10n.invoiceReviewNote, Text(invoice.reviewNote!)),
        if (date != null) DetailRow(l10n.invoiceDate, Text(date.format(locale))),
        if (due != null) DetailRow(l10n.invoiceDueDate, Text(due.format(locale))),
        if (invoice.note != null) DetailRow(l10n.stockNote, Text(invoice.note!)),
        if (lines.isNotEmpty) ...[
          SectionHeader(l10n.stockProducts),
          for (final line in lines) InvoiceLineTile(line: line),
        ],
        SectionHeader(l10n.orderTotals),
        DetailRow(l10n.invoiceGoods, MoneyText(invoice.goodsAmount ?? 0)),
        if ((invoice.discountAmount ?? 0) != 0)
          DetailRow(l10n.orderDiscount, MoneyText(-(invoice.discountAmount ?? 0))),
        if ((invoice.taxAmount ?? 0) != 0) DetailRow(l10n.orderTax, MoneyText(invoice.taxAmount ?? 0)),
        for (final charge in invoice.charges ?? const <InvoiceChargeView>[])
          DetailRow(charge.label ?? '', MoneyText(charge.amount ?? 0)),
        DetailRow(l10n.orderTotal, MoneyText(invoice.totalAmount ?? 0, style: bold)),
        if ((invoice.creditedAmount ?? 0) != 0)
          DetailRow(l10n.creditNotesTab, MoneyText(-(invoice.creditedAmount ?? 0))),
        if ((invoice.adjustedAmount ?? 0) != 0)
          DetailRow(l10n.adjustmentsTab, MoneyText(-(invoice.adjustedAmount ?? 0))),
        if ((invoice.allocatedAmount ?? 0) != 0)
          DetailRow(l10n.invoicePaid, MoneyText(-(invoice.allocatedAmount ?? 0))),
        // Nothing is owed while prices are missing.
        if (!pricePending) DetailRow(l10n.invoiceOutstanding, MoneyText(invoice.outstandingAmount ?? 0, style: bold)),
        if (onOpenPayments != null)
          ListTile(
            leading: const Icon(Icons.call_split_outlined),
            title: Text(l10n.invoicePaymentsApplied),
            trailing: const Icon(Icons.chevron_right),
            onTap: onOpenPayments,
          ),
        if ((invoice.dispatches ?? const []).isNotEmpty) ...[
          SectionHeader(l10n.orderDispatches),
          for (final d in invoice.dispatches ?? const <DispatchLinkView>[])
            ListTile(
              leading: const Icon(Icons.local_shipping_outlined),
              title: Text(d.dispatchNumber ?? ''),
              subtitle: d.linkedAt == null ? null : Text(day(d.linkedAt!)),
              trailing: onOpenDispatch == null ? null : const Icon(Icons.chevron_right),
              onTap: onOpenDispatch == null || d.dispatchId == null ? null : () => onOpenDispatch!(d.dispatchId!),
            ),
        ],
        if ((invoice.credits ?? const []).isNotEmpty) ...[
          SectionHeader(l10n.featureCreditNotes),
          for (final c in invoice.credits ?? const <CreditRef>[])
            _CreditRefTile(credit: c, onTap: () => onOpenCredit(c)),
        ],
        if (invoice.id != null)
          AuditTimeline(resourceId: invoice.id!, title: invoiceTitle(l10n, invoice.number, invoice.kind?.json)),
      ],
    );
  }
}

/// One product line of an invoice DispatchPay issued: quantity, price,
/// discount and tax, and its total, or that it has no price yet.
class InvoiceLineTile extends StatelessWidget {
  const InvoiceLineTile({super.key, required this.line});

  final InvoiceLineView line;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final quantity = line.quantity.toDecimalOrNull();
    final quantityText = quantity == null ? line.quantity ?? '' : Quantity.format(quantity, locale: locale);
    final price = line.unitPrice;
    String percent(String? wire) => wire.toDecimalOrNull()?.toString() ?? '0';
    final hasRates =
        (line.discountPercent.toDecimalOrNull() ?? Decimal.zero) != Decimal.zero ||
        (line.taxRate.toDecimalOrNull() ?? Decimal.zero) != Decimal.zero;
    return ListTile(
      title: Text(line.productName ?? line.sku ?? ''),
      subtitle: Text(
        [
          if (price == null)
            '$quantityText ${line.unit ?? ''} · ${l10n.invoiceLineNoPrice}'
          else
            l10n.invoiceLineQuantityPrice(quantityText, line.unit ?? '', Money.format(price, locale: locale)),
          if (hasRates) l10n.invoiceLineRates(percent(line.discountPercent), percent(line.taxRate)),
        ].join('\n'),
      ),
      trailing: line.totalAmount == null
          ? Icon(Icons.error_outline, color: theme.colorScheme.tertiary)
          : MoneyText(line.totalAmount!),
    );
  }
}

class _CreditRefTile extends StatelessWidget {
  const _CreditRefTile({required this.credit, required this.onTap});

  final CreditRef credit;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final kind = CreditKind.fromJson(credit.kind);
    final date = LocalDate.tryParse(credit.date);
    final status = credit.status?.json;
    return ListTile(
      leading: Icon(kind == CreditKind.adjustment ? Icons.tune : Icons.rule_outlined),
      title: Text(creditTitle(l10n, kind, credit.number)),
      subtitle: Text([creditTypeLabel(l10n, kind, credit.type), if (date != null) date.format(locale)].join(' · ')),
      trailing: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          MoneyText(credit.amount ?? 0),
          StatusChip(label: creditStatusLabel(l10n, status), tone: creditStatusTone(status)),
        ],
      ),
      onTap: onTap,
    );
  }
}

/// Asks what was done about a flagged invoice; the note is required.
class _ReviewDialog extends StatefulWidget {
  const _ReviewDialog();

  @override
  State<_ReviewDialog> createState() => _ReviewDialogState();
}

class _ReviewDialogState extends State<_ReviewDialog> {
  final _note = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    if (_note.text.trim().isEmpty) {
      setState(() => _error = context.l10n.invoiceReviewNoteRequired);
      return;
    }
    Navigator.of(context).pop(_note.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.invoiceReviewResolve),
      content: TextField(
        controller: _note,
        autofocus: true,
        maxLength: 500,
        maxLines: 3,
        minLines: 1,
        decoration: InputDecoration(labelText: l10n.invoiceReviewNote, errorText: _error),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonCancel)),
        FilledButton(onPressed: _submit, child: Text(l10n.commonSave)),
      ],
    );
  }
}
