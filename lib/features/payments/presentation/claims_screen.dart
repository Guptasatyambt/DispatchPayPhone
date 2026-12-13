import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/payment_claim_view.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../data/payments_repository.dart';
import 'claim_detail_screen.dart';
import 'claim_editor_screen.dart';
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
    return Scaffold(
      appBar: widget.customerId == null ? null : AppBar(title: Text(widget.customerName ?? l10n.featurePaymentClaims)),
      body: Column(
        children: [
          InfoBanner(text: l10n.claimsHelp),
          StatusFilter(
            options: [
              (ClaimStatus.submitted, claimState(l10n, ClaimStatus.submitted).$1),
              (ClaimStatus.received, claimState(l10n, ClaimStatus.received).$1),
              (ClaimStatus.withdrawn, claimState(l10n, ClaimStatus.withdrawn).$1),
              (null, l10n.stockAllTypes),
            ],
            selected: status,
            onSelected: (s) => setState(() => _status = s),
          ),
          const Divider(height: 1),
          Expanded(
            child: PagedListView<PaymentClaimView>(
              key: ValueKey((status, _generation)),
              loader: (next) => repository.claims(next, status: status, customerId: widget.customerId),
              emptyMessage: l10n.claimsEmpty,
              itemBuilder: (context, claim) => ClaimTile(claim: claim, onTap: () => _open(claim.id!)),
            ),
          ),
        ],
      ),
      floatingActionButton: holds(ref, 'PAYMENT_CLAIM_SUBMIT')
          ? FloatingActionButton.extended(onPressed: _create, icon: const Icon(Icons.add), label: Text(l10n.claimNew))
          : null,
    );
  }
}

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
    return ListTile(
      onTap: onTap,
      leading: const Icon(Icons.fact_check_outlined),
      title: Text(claim.customer?.name ?? ''),
      subtitle: Text(
        [
          claim.number,
          methodLabel(l10n, claim.method?.json),
          claim.reference,
          paidOn?.format(locale),
        ].nonNulls.where((s) => s.isNotEmpty).join(' · '),
      ),
      trailing: AmountAndStatus(amount: claim.amount ?? 0, label: state, tone: tone),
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

/// A short explanation above a list or form.
class InfoBanner extends StatelessWidget {
  const InfoBanner({super.key, required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(Icons.info_outline, size: 18, color: theme.colorScheme.outline),
          const SizedBox(width: 8),
          Expanded(child: Text(text, style: theme.textTheme.bodySmall)),
        ],
      ),
    );
  }
}
