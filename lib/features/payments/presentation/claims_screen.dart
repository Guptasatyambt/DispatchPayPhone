import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/payment_claim_view.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../reports/data/reports_repository.dart';
import '../data/payments_repository.dart';
import 'claim_detail_screen.dart';
import 'claim_editor_screen.dart';
import 'money_summary.dart';
import 'payment_texts.dart';

/// Payment claims, newest first: what customers say they paid. Open claims
/// come first. With only `PAYMENT_CLAIM_SUBMIT` a member sees their own.
class ClaimsScreen extends ConsumerStatefulWidget {
  const ClaimsScreen({super.key, this.customerId, this.customerName});

  /// Only this customer's claims; the screen then has its own app bar.
  final String? customerId;
  final String? customerName;

  @override
  ConsumerState<ClaimsScreen> createState() => _ClaimsScreenState();
}

class _ClaimsScreenState extends ConsumerState<ClaimsScreen> {
  String? _status = ClaimStatus.submitted;
  int _generation = 0;

  Future<void> _open(String id) async {
    await pushPage<void>(context, ClaimDetailScreen(claimId: id));
    ref.invalidate(unmatchedReportProvider(null));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _create() async {
    final id = await pushPage<String>(
      context,
      ClaimEditorScreen(customerId: widget.customerId, customerName: widget.customerName),
    );
    if (id == null || !mounted) return;
    setState(() => _status = ClaimStatus.submitted);
    await _open(id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(paymentsRepositoryProvider);
    final status = _status;
    final everyone = widget.customerId == null;
    return DesignScaffold(
      title: everyone ? null : widget.customerName ?? l10n.featurePaymentClaims,
      body: PagedListView<PaymentClaimView>(
        key: ValueKey((status, _generation)),
        loader: (next) => repository.claims(next, status: status, customerId: widget.customerId),
        emptyMessage: l10n.claimsEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: everyone ? l10n.featurePaymentClaims : null,
          subtitle: l10n.claimsListSubtitle,
          showPeriod: false,
          summary: everyone ? moneySummaryCards(ref, MoneyCards.claims) : const [],
          actions: InfoBanner(text: l10n.claimsHelp, inset: false),
          filters: FilterBar(
            pills: FilterPills<String?>(
              options: statusOptions(
                [ClaimStatus.submitted, ClaimStatus.received, ClaimStatus.withdrawn],
                (s) => claimState(l10n, s),
                allLabel: l10n.stockAllTypes,
                allFirst: false,
              ),
              selected: status,
              onSelected: (s) => setState(() => _status = s),
            ),
          ),
        ),
        itemBuilder: (context, claim) => ClaimTile(claim: claim, onTap: () => _open(claim.id!)),
      ),
      floatingActionButton: holds(ref, 'PAYMENT_CLAIM_SUBMIT')
          ? FloatingActionButton.extended(onPressed: _create, icon: const Icon(Icons.add), label: Text(l10n.claimNew))
          : null,
    );
  }
}

/// A payment claim in a list: customer, number, method, reference and the
/// day it was paid, amount and status.
class ClaimTile extends StatelessWidget {
  const ClaimTile({super.key, required this.claim, this.onTap});

  final PaymentClaimView claim;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = claimState(l10n, claim.status?.json);
    final paidOn = LocalDate.tryParse(claim.paidOn);
    return DashboardRow(
      icon: Icons.fact_check_outlined,
      accent: BrandAccent.purple,
      title: claim.customer?.name ?? '',
      subtitle: [
        claim.number,
        methodLabel(l10n, claim.method?.json),
        claim.reference,
        paidOn?.format(locale),
      ].nonNulls.where((s) => s.isNotEmpty).join(' · '),
      badge: StatusChip(label: state, tone: tone),
      trailing: RowAmount(claim.amount ?? 0),
      onTap: onTap,
    );
  }
}

/// An amount over its status, at the end of a list row.
class AmountAndStatus extends StatelessWidget {
  const AmountAndStatus({super.key, required this.amount, required this.label, required this.tone});

  final int amount;
  final String label;
  final StatusTone tone;

  @override
  Widget build(BuildContext context) => Column(
    mainAxisAlignment: MainAxisAlignment.center,
    crossAxisAlignment: CrossAxisAlignment.end,
    children: [
      MoneyText(amount, style: Theme.of(context).textTheme.titleSmall),
      StatusChip(label: label, tone: tone),
    ],
  );
}

/// A row of status filters; null is "All".
class StatusFilter extends StatelessWidget {
  const StatusFilter({super.key, required this.options, required this.selected, required this.onSelected});

  final List<(String?, String)> options;
  final String? selected;
  final ValueChanged<String?> onSelected;

  @override
  Widget build(BuildContext context) => SingleChildScrollView(
    scrollDirection: Axis.horizontal,
    padding: const EdgeInsets.fromLTRB(12, 4, 12, 4),
    child: Row(
      children: [
        for (final (value, label) in options)
          Padding(
            padding: const EdgeInsets.only(right: 8),
            child: ChoiceChip(label: Text(label), selected: selected == value, onSelected: (_) => onSelected(value)),
          ),
      ],
    ),
  );
}

/// A short explanation above a list or form, on a pale blue panel.
class InfoBanner extends StatelessWidget {
  const InfoBanner({super.key, required this.text, this.inset = true});

  final String text;

  /// With the page margin around it, for pages whose list has none.
  final bool inset;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final blue = BrandAccent.blue.of(context);
    final banner = Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      decoration: BoxDecoration(
        color: BrandAccent.blue.wash(context, strength: 0.07),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: blue.withValues(alpha: 0.18)),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 18, color: blue),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: theme.textTheme.bodySmall)),
        ],
      ),
    );
    if (!inset) return banner;
    return Padding(padding: const EdgeInsets.fromLTRB(16, 12, 16, 4), child: banner);
  }
}
