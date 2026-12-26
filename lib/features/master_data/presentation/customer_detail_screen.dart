import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/customer_detail.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../allocations/presentation/allocations_screen.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../payments/presentation/payments_screen.dart';
import '../../receivables/presentation/invoices_screen.dart';
import '../../receivables/presentation/statement_screen.dart';
import '../../reminders/presentation/sms_consent_section.dart';
import '../data/master_data_repository.dart';
import 'common.dart';
import 'customer_form_screen.dart';

/// A customer's details. Credit limit and payment terms show only to members
/// who may see receivables (the backend leaves them out for anyone else).
class CustomerDetailScreen extends ConsumerStatefulWidget {
  const CustomerDetailScreen({super.key, required this.customerId});

  final String customerId;

  @override
  ConsumerState<CustomerDetailScreen> createState() => _CustomerDetailScreenState();
}

class _CustomerDetailScreenState extends ConsumerState<CustomerDetailScreen> {
  void _reload() => ref.invalidate(customerProvider(widget.customerId));

  Future<void> _edit(CustomerDetail customer) async {
    final saved = await pushPage<CustomerDetail>(context, CustomerFormScreen(existing: customer));
    if (saved != null) _reload();
  }

  Future<void> _addAlias(CustomerDetail customer) async {
    final l10n = context.l10n;
    final repository = ref.read(masterDataRepositoryProvider);
    final key = CommandKey();
    final added = await showTextEntryDialog<CustomerDetail>(
      context: context,
      title: l10n.mdAliasAdd,
      label: l10n.mdAliasLabel,
      helper: l10n.mdAliasHelp,
      maxLength: 120,
      field: 'alias',
      submit: (alias) async {
        try {
          return await repository.addCustomerAlias(customer.id!, alias, key);
        } on Object catch (error) {
          if (!outcomeUnknown(error)) key.reset();
          rethrow;
        }
      },
    );
    if (added != null) _reload();
  }

  Future<void> _addOpeningBalance(CustomerDetail customer) async {
    final saved = await showOpeningBalanceDialog(context, customer.id!);
    if (saved == true) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final customer = ref.watch(customerProvider(widget.customerId));
    final loaded = customer.value;
    return Scaffold(
      appBar: AppBar(
        title: Text(loaded?.name ?? ''),
        actions: [
          if (holds(ref, 'CUSTOMER_MANAGE') && loaded != null)
            IconButton(icon: const Icon(Icons.edit), tooltip: l10n.mdEdit, onPressed: () => _edit(loaded)),
        ],
      ),
      body: switch (customer) {
        AsyncData(:final value) => RefreshIndicator(
          onRefresh: () => ref.refresh(customerProvider(widget.customerId).future),
          child: _body(value),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
    );
  }

  Widget _body(CustomerDetail customer) {
    final l10n = context.l10n;
    final canManage = holds(ref, 'CUSTOMER_MANAGE');
    final canSeeCredit = holds(ref, 'CUSTOMER_RECEIVABLES_READ');
    final canAddOpening = holds(ref, 'INVOICE_MANAGE');
    final muted = TextStyle(color: Theme.of(context).colorScheme.outline);
    final aliases = customer.aliases ?? const [];
    final credit = customer.credit;
    final opening = customer.openingBalance;
    final openingDate = LocalDate.tryParse(opening?.asOfDate);
    final id = customer.id;
    final name = customer.name ?? '';
    final links = [
      if (holds(ref, 'INVOICE_READ')) ...[
        DashboardAction(
          icon: Icons.receipt_long,
          label: l10n.statementTitle,
          accent: BrandAccent.navy,
          onTap: () => pushPage<void>(context, StatementScreen(customerId: id!, customerName: name)),
        ),
        DashboardAction(
          icon: Icons.request_quote,
          label: l10n.featureInvoices,
          accent: BrandAccent.blue,
          onTap: () => pushPage<void>(context, InvoicesScreen(customerId: id, customerName: name)),
        ),
      ],
      if (holds(ref, 'PAYMENT_READ')) ...[
        DashboardAction(
          icon: Icons.currency_rupee,
          label: l10n.featurePayments,
          accent: BrandAccent.green,
          onTap: () => pushPage<void>(context, PaymentsScreen(customerId: id, customerName: name)),
        ),
        DashboardAction(
          icon: Icons.fact_check,
          label: l10n.featurePaymentClaims,
          accent: BrandAccent.orange,
          onTap: () => pushPage<void>(context, ClaimsScreen(customerId: id, customerName: name)),
        ),
        DashboardAction(
          icon: Icons.savings,
          label: l10n.advancesTitle,
          accent: BrandAccent.purple,
          onTap: () => pushPage<void>(context, AdvancesScreen(customerId: id, customerName: name)),
        ),
      ],
    ];
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: BrandAccent.purple,
          icon: Icons.storefront,
          title: name,
          meta: ['@${customer.username ?? ''}', ?customer.phone].join(' · '), // l10n-ignore
        ),
        if (links.isNotEmpty) ...[const SizedBox(height: 16), ActionTiles(actions: links)],
        DetailSection(
          title: l10n.customerDetailsTitle,
          children: [
            DetailRow(l10n.customerUsername, Text('@${customer.username ?? ''}')), // l10n-ignore
            if (customer.contactPerson != null) DetailRow(l10n.customerContactPerson, Text(customer.contactPerson!)),
            if (customer.phone != null) DetailRow(l10n.customerPhone, Text(customer.phone!)),
            if (customer.address != null) DetailRow(l10n.customerAddress, Text(customer.address!)),
          ],
        ),
        if (canSeeCredit && credit != null)
          DetailSection(
            title: l10n.customerCredit,
            children: [
              DetailRow(
                l10n.customerCreditLimit,
                credit.creditLimit == null
                    ? Text(l10n.customerNoCreditLimit, style: muted)
                    : MoneyText(credit.creditLimit!),
              ),
              if (credit.paymentTermsDays != null)
                DetailRow(l10n.customerPaymentTerms, Text(l10n.customerTermsDays(credit.paymentTermsDays!))),
            ],
          ),
        if (opening?.amount != null)
          DetailSection(
            title: l10n.customerOpeningBalance,
            children: [
              DetailRow(l10n.customerOpeningAmount, MoneyText(opening!.amount!)),
              if (openingDate != null) DetailRow(l10n.customerOpeningAsOf, LocalDateText(openingDate)),
            ],
          )
        else if (canAddOpening)
          DetailSection(
            title: l10n.customerOpeningBalance,
            trailing: TextButton(onPressed: () => _addOpeningBalance(customer), child: Text(l10n.customerOpeningAdd)),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Text(l10n.customerOpeningHelp, style: muted),
              ),
            ],
          ),
        if (holds(ref, 'REMINDER_MANAGE') && id != null) SmsConsentSection(customerId: id, customerName: name),
        DetailSection(
          title: l10n.mdAliases,
          trailing: canManage ? TextButton(onPressed: () => _addAlias(customer), child: Text(l10n.mdAliasAdd)) : null,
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
        if (id != null) AuditTimeline(resourceId: id, title: name),
      ],
    );
  }
}
