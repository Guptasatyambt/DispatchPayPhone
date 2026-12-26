import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/allocation_detail_view.dart';
import '../../../core/api/generated/models/customer_advance_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/data/audit_repository.dart';
import '../../audit/presentation/audit_texts.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../payments/presentation/money_summary.dart';
import '../../payments/presentation/payment_form.dart';
import '../../payments/presentation/payments_screen.dart';
import '../../receivables/data/receivables_repository.dart';
import '../../receivables/presentation/credit_detail_screen.dart';
import '../../receivables/presentation/invoice_detail_screen.dart';
import '../../reports/data/reports_repository.dart';
import '../data/allocations_repository.dart';
import 'allocation_texts.dart';
import 'apply_screen.dart';

/// Money and credit notes applied to invoices, newest first. Customer
/// advances (what is still waiting to be applied) open from the top.
class AllocationsScreen extends ConsumerStatefulWidget {
  const AllocationsScreen({super.key, this.invoiceId, this.title});

  /// Only what was applied to this invoice; the screen then has its own app bar.
  final String? invoiceId;
  final String? title;

  @override
  ConsumerState<AllocationsScreen> createState() => _AllocationsScreenState();
}

class _AllocationsScreenState extends ConsumerState<AllocationsScreen> {
  String? _status = AllocationState.active;
  int _generation = 0;

  Future<void> _open(String id) async {
    await pushPage<void>(context, AllocationDetailScreen(allocationId: id));
    ref.invalidate(unmatchedReportProvider(null));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _advances() async {
    await pushPage<void>(context, const AdvancesScreen());
    ref.invalidate(unmatchedReportProvider(null));
    if (mounted) setState(() => _generation++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(allocationsRepositoryProvider);
    final status = _status;
    final everyone = widget.invoiceId == null;
    return DesignScaffold(
      title: everyone ? null : widget.title ?? l10n.featureAllocations,
      body: PagedListView<AllocationDetailView>(
        key: ValueKey((status, _generation)),
        loader: (next) => repository.allocations(next, status: status, invoiceId: widget.invoiceId),
        emptyMessage: l10n.allocationsEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: everyone ? l10n.featureAllocations : null,
          subtitle: l10n.allocationsListSubtitle,
          showPeriod: false,
          summary: everyone ? moneySummaryCards(ref, MoneyCards.allocations) : const [],
          actions: everyone
              ? ActionTiles(
                  actions: [
                    DashboardAction(
                      icon: Icons.savings_outlined,
                      label: l10n.advancesTitle,
                      accent: BrandAccent.purple,
                      onTap: _advances,
                    ),
                  ],
                )
              : null,
          filters: FilterBar(
            pills: FilterPills<String?>(
              options: statusOptions(
                [AllocationState.active, AllocationState.reversed],
                (s) => allocationStatusState(l10n, s),
                allLabel: l10n.stockAllTypes,
                allFirst: false,
              ),
              selected: status,
              onSelected: (s) => setState(() => _status = s),
            ),
          ),
        ),
        itemBuilder: (context, a) => AllocationTile(allocation: a, onTap: () => _open(a.id!)),
      ),
    );
  }
}

/// An allocation in a list: customer and invoice, where the money came
/// from and when, amount and status.
class AllocationTile extends StatelessWidget {
  const AllocationTile({super.key, required this.allocation, this.onTap});

  final AllocationDetailView allocation;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = allocationStatusState(l10n, allocation.status?.json);
    return DashboardRow(
      icon: Icons.call_split,
      accent: BrandAccent.purple,
      title: [allocation.customer?.name, allocation.invoiceNumber ?? l10n.customerOpeningBalance].nonNulls.join(' · '),
      subtitle: [
        l10n.allocationFrom(allocation.number ?? ''),
        LocalDate.tryParse(allocation.allocatedOn)?.format(locale),
      ].nonNulls.join(' · '),
      badge: StatusChip(label: state, tone: tone),
      trailing: RowAmount(allocation.amount ?? 0),
      onTap: onTap,
    );
  }
}

/// One allocation: what was applied to which invoice, how and by whom.
/// Members with `ALLOCATION_MANAGE` take an active one back with a reason,
/// reopening the invoice.
class AllocationDetailScreen extends ConsumerStatefulWidget {
  const AllocationDetailScreen({super.key, required this.allocationId});

  final String allocationId;

  @override
  ConsumerState<AllocationDetailScreen> createState() => _AllocationDetailScreenState();
}

class _AllocationDetailScreenState extends ConsumerState<AllocationDetailScreen> {
  final _key = CommandKey();
  bool _busy = false;

  void _reload() => ref.invalidate(allocationProvider(widget.allocationId));

  Future<void> _reverse(AllocationDetailView allocation) async {
    final l10n = context.l10n;
    final reason = await showReasonDialog(
      context,
      title: l10n.allocationReverseTitle,
      body: l10n.allocationReverseBody(allocation.invoiceNumber ?? l10n.customerOpeningBalance),
      action: l10n.allocationReverse,
      fieldLabel: l10n.payReason,
      destructive: true,
    );
    if (reason == null || !mounted) return;
    setState(() => _busy = true);
    await runCommand(
      context,
      _key,
      () => ref.read(allocationsRepositoryProvider).reverse(allocation, reason, _key),
      done: l10n.allocationReversed,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final allocation = ref.watch(allocationProvider(widget.allocationId));
    final value = allocation.value;
    final canReverse = value?.status?.json == AllocationState.active && holds(ref, 'ALLOCATION_MANAGE');
    return Scaffold(
      appBar: AppBar(title: Text(l10n.featureAllocations)),
      body: switch (allocation) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(allocationProvider(widget.allocationId).future),
          child: _AllocationBody(allocation: value),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: canReverse
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: OutlinedButton(
                  onPressed: _busy ? null : () => _reverse(value!),
                  child: Text(l10n.allocationReverse),
                ),
              ),
            )
          : null,
    );
  }
}

class _AllocationBody extends ConsumerWidget {
  const _AllocationBody({required this.allocation});

  final AllocationDetailView allocation;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = allocationStatusState(l10n, allocation.status?.json);
    final self = ref.watch(businessAccessProvider).value?.membershipId;
    final names = ref.watch(memberNamesProvider).value ?? const {};
    String who(String? id) => memberLabel(l10n, id, self: self, names: names);
    final reversal = allocation.reversal;
    final fromPayment = allocation.fromType?.json == AdvanceType.payment;
    final allocatedOn = LocalDate.tryParse(allocation.allocatedOn)?.format(locale);
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: BrandAccent.purple,
          icon: Icons.call_split,
          title: allocation.customer?.name ?? '',
          meta: [allocationSourceLabel(l10n, allocation.source?.json), allocatedOn].nonNulls.join(' · '),
          value: MoneyText(allocation.amount ?? 0),
          status: StatusChip(label: state, tone: tone),
        ),
        const SizedBox(height: 12),
        DashboardRow(
          icon: Icons.request_quote_outlined,
          accent: BrandAccent.blue,
          title: allocation.invoiceNumber ?? l10n.customerOpeningBalance,
          subtitle: l10n.allocationToInvoice,
          onTap: allocation.invoiceId == null || !holds(ref, 'INVOICE_READ')
              ? null
              : () => pushPage<void>(context, InvoiceDetailScreen(invoiceId: allocation.invoiceId!)),
        ),
        DashboardRow(
          icon: fromPayment ? Icons.payments_outlined : Icons.receipt_outlined,
          accent: fromPayment ? BrandAccent.green : BrandAccent.orange,
          title: allocation.number ?? '',
          subtitle: fromPayment ? l10n.allocationFromMoney : l10n.creditNote,
          onTap: allocation.fromId == null
              ? null
              : () => pushPage<void>(
                  context,
                  fromPayment
                      ? PaymentDetailScreen(recordId: allocation.fromId!)
                      : CreditDetailScreen(kind: CreditKind.creditNote, creditId: allocation.fromId!),
                ),
        ),
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            if (allocatedOn != null) DetailRow(l10n.allocateOn, Text(allocatedOn)),
            DetailRow(l10n.allocationHow, Text(allocationSourceLabel(l10n, allocation.source?.json))),
            DetailRow(l10n.allocationBy, Text(who(allocation.createdByMembershipId))),
            if (allocation.note != null) DetailRow(l10n.stockNote, Text(allocation.note!)),
          ],
        ),
        if (reversal != null)
          DetailSection(
            title: l10n.cashReversalTitle,
            children: [
              if (reversal.reason != null) DetailRow(l10n.payReason, Text(reversal.reason!)),
              if (LocalDate.tryParse(reversal.reversedOn)?.format(locale) case final d?)
                DetailRow(l10n.payReversedOn, Text(d)),
              DetailRow(l10n.payReversedBy, Text(who(reversal.reversedByMembershipId))),
            ],
          ),
        if (allocation.id != null) AuditTimeline(resourceId: allocation.id!, title: allocation.number ?? ''),
      ],
    );
  }
}

/// What customers have paid or been credited but not yet applied to
/// invoices. Members with `ALLOCATION_MANAGE` apply it from here.
class AdvancesScreen extends ConsumerStatefulWidget {
  const AdvancesScreen({super.key, this.customerId, this.customerName});

  final String? customerId;
  final String? customerName;

  @override
  ConsumerState<AdvancesScreen> createState() => _AdvancesScreenState();
}

class _AdvancesScreenState extends ConsumerState<AdvancesScreen> {
  String? _type;
  int _generation = 0;

  Future<void> _open(CustomerAdvanceView advance) async {
    if (holds(ref, 'ALLOCATION_MANAGE')) {
      await pushPage<bool>(
        context,
        AllocateScreen(
          targetId: advance.id!,
          advance: true,
          customerId: advance.customer?.id,
          customerName: advance.customer?.name,
          available: advance.unappliedAmount ?? 0,
        ),
      );
    } else if (advance.type?.json == AdvanceType.payment) {
      await pushPage<void>(context, PaymentDetailScreen(recordId: advance.id!));
    } else {
      await pushPage<void>(context, CreditDetailScreen(kind: CreditKind.creditNote, creditId: advance.id!));
    }
    if (mounted) setState(() => _generation++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final language = Localizations.localeOf(context).languageCode;
    final repository = ref.read(allocationsRepositoryProvider);
    final type = _type;
    return DesignScaffold(
      title: widget.customerName ?? l10n.advancesTitle,
      body: PagedListView<CustomerAdvanceView>(
        key: ValueKey((type, _generation)),
        loader: (next) => repository.advances(next, customerId: widget.customerId, type: type),
        emptyMessage: l10n.advancesEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          summary: widget.customerId == null ? moneySummaryCards(ref, MoneyCards.allocations) : const [],
          actions: InfoBanner(text: l10n.advancesHelp, inset: false),
          filters: FilterBar(
            pills: FilterPills<String?>(
              options: [
                (value: null, label: l10n.stockAllTypes, accent: BrandAccent.navy, icon: Icons.apps),
                (
                  value: AdvanceType.payment,
                  label: advanceTypeLabel(l10n, AdvanceType.payment),
                  accent: BrandAccent.green,
                  icon: Icons.payments_outlined,
                ),
                (
                  value: AdvanceType.creditNote,
                  label: advanceTypeLabel(l10n, AdvanceType.creditNote),
                  accent: BrandAccent.blue,
                  icon: Icons.receipt_outlined,
                ),
              ],
              selected: type,
              onSelected: (t) => setState(() => _type = t),
            ),
          ),
        ),
        itemBuilder: (context, a) {
          final payment = a.type?.json == AdvanceType.payment;
          return DashboardRow(
            icon: payment ? Icons.payments_outlined : Icons.receipt_outlined,
            accent: payment ? BrandAccent.green : BrandAccent.blue,
            title: a.customer?.name ?? '',
            subtitle: [
              advanceTypeLabel(l10n, a.type?.json),
              a.number,
              LocalDate.tryParse(a.date)?.format(locale),
            ].nonNulls.join(' · '),
            trailing: RowAmount(
              a.unappliedAmount ?? 0,
              caption: l10n.advanceOf(Money.format(a.amount ?? 0, locale: language)),
            ),
            onTap: a.id == null ? null : () => _open(a),
          );
        },
      ),
    );
  }
}
