import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/claim_invoice_view.dart';
import '../../../core/api/generated/models/payment_claim_view.dart';
import '../../../core/api/generated/models/proof_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/data/audit_repository.dart';
import '../../audit/presentation/audit_texts.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../imports/data/import_repository.dart';
import '../../master_data/presentation/common.dart';
import '../../receivables/presentation/invoice_detail_screen.dart';
import '../data/payments_repository.dart';
import 'claims_screen.dart';
import 'payment_form.dart';
import 'payment_texts.dart';

/// One claim: what the customer says they paid, the screenshots that back
/// it, and whether money has answered it. Its submitter or the owner adds
/// screenshots and withdraws it.
class ClaimDetailScreen extends ConsumerStatefulWidget {
  const ClaimDetailScreen({super.key, required this.claimId});

  final String claimId;

  @override
  ConsumerState<ClaimDetailScreen> createState() => _ClaimDetailScreenState();
}

class _ClaimDetailScreenState extends ConsumerState<ClaimDetailScreen> {
  final _key = CommandKey();
  bool _busy = false;

  void _reload() => ref.invalidate(claimProvider(widget.claimId));

  Future<void> _attach(PaymentClaimView claim) async {
    final l10n = context.l10n;
    final file = await ref.read(proofPickerProvider)();
    if (file == null || !mounted) return;
    setState(() => _busy = true);
    final proof = await runCommand(
      context,
      _key,
      () => ref.read(paymentsRepositoryProvider).attachProof(claim.id!, file, _key),
    );
    if (!mounted) return;
    setState(() => _busy = false);
    _reload();
    if (proof == null) return;
    final rejected = proof.status?.json == ProofStatus.rejected;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(rejected ? l10n.proofRejectedBecause(proof.rejectionReason ?? '') : l10n.proofAdded)),
      );
  }

  Future<void> _withdraw(PaymentClaimView claim) async {
    final l10n = context.l10n;
    final note = await showReasonDialog(
      context,
      title: l10n.claimWithdrawTitle,
      body: l10n.claimWithdrawBody,
      action: l10n.claimWithdraw,
      fieldLabel: l10n.stockNote,
      required: false,
      destructive: true,
    );
    if (note == null || !mounted) return;
    setState(() => _busy = true);
    await runCommand(
      context,
      _key,
      () => ref.read(paymentsRepositoryProvider).withdrawClaim(claim, note, _key),
      done: l10n.claimWithdrawn,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    _reload();
  }

  Future<void> _download(ProofView proof) async {
    final l10n = context.l10n;
    final link = await runCommand(context, _key, () => ref.read(paymentsRepositoryProvider).proofDownload(proof.id!));
    if (link?.url == null || !mounted) return;
    final opened = await ref.read(linkOpenerProvider)(Uri.parse(link!.url!));
    if (!opened && mounted) {
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.linkOpenFailed)));
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final claim = ref.watch(claimProvider(widget.claimId));
    final access = ref.watch(businessAccessProvider).value;
    final value = claim.value;
    final mine = value?.submittedByMembershipId != null && value?.submittedByMembershipId == access?.membershipId;
    final canAct = value?.status?.json == ClaimStatus.submitted && (mine || (access?.isOwner ?? false));
    return Scaffold(
      appBar: AppBar(title: Text(value?.number ?? l10n.featurePaymentClaims)),
      body: switch (claim) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(claimProvider(widget.claimId).future),
          child: _ClaimBody(claim: value, onDownload: _download),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: canAct
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  children: [
                    OutlinedButton(onPressed: _busy ? null : () => _withdraw(value!), child: Text(l10n.claimWithdraw)),
                    FilledButton.icon(
                      onPressed: _busy ? null : () => _attach(value!),
                      icon: const Icon(Icons.attach_file),
                      label: Text(l10n.proofAdd),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}

class _ClaimBody extends ConsumerWidget {
  const _ClaimBody({required this.claim, required this.onDownload});

  final PaymentClaimView claim;
  final ValueChanged<ProofView> onDownload;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = claimState(l10n, claim.status?.json);
    final paidOn = LocalDate.tryParse(claim.paidOn);
    final self = ref.watch(businessAccessProvider).value?.membershipId;
    final names = ref.watch(memberNamesProvider).value ?? const {};
    final proofs = claim.proofs ?? const <ProofView>[];
    final canOpenInvoices = holds(ref, 'INVOICE_READ');
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: BrandAccent.purple,
          icon: Icons.fact_check_outlined,
          title: claim.customer?.name ?? '',
          meta: [methodLabel(l10n, claim.method?.json), claim.number].nonNulls.join(' · '),
          value: MoneyText(claim.amount ?? 0),
          status: StatusChip(label: state, tone: tone),
        ),
        if (claim.status?.json == ClaimStatus.submitted) ...[
          const SizedBox(height: 8),
          InfoBanner(text: l10n.claimNotMoney, inset: false),
        ],
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            if (claim.reference != null) DetailRow(l10n.claimReference, SelectableText(claim.reference!)),
            if (paidOn != null) DetailRow(l10n.claimPaidOn, Text(paidOn.format(locale))),
            DetailRow(
              l10n.claimSubmittedBy,
              Text(memberLabel(l10n, claim.submittedByMembershipId, self: self, names: names)),
            ),
            if (claim.note != null) DetailRow(l10n.stockNote, Text(claim.note!)),
            if (claim.status?.json == ClaimStatus.withdrawn && claim.withdrawalNote != null)
              DetailRow(l10n.claimWithdrawNote, Text(claim.withdrawalNote!)),
          ],
        ),
        if ((claim.invoices ?? const []).isNotEmpty)
          DetailSection(
            title: l10n.claimInvoices,
            children: [
              for (final ClaimInvoiceView i in claim.invoices!)
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.request_quote_outlined),
                  title: Text(i.invoiceNumber ?? l10n.creditInvoice),
                  trailing: i.amount == null ? null : MoneyText(i.amount!),
                  onTap: canOpenInvoices && i.invoiceId != null
                      ? () => pushPage<void>(context, InvoiceDetailScreen(invoiceId: i.invoiceId!))
                      : null,
                ),
            ],
          ),
        DetailSection(
          title: l10n.proofsTitle,
          children: [
            if (proofs.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
                child: Text(l10n.proofsEmpty, style: theme.textTheme.bodySmall),
              ),
            for (final proof in proofs)
              ListTile(
                leading: Icon(
                  proof.contentType == 'application/pdf' ? Icons.picture_as_pdf_outlined : Icons.image_outlined,
                ),
                title: Text(proof.fileName ?? ''),
                subtitle: proof.rejectionReason == null ? null : Text(proof.rejectionReason!),
                trailing: StatusChip(
                  label: proofState(l10n, proof.status?.json).$1,
                  tone: proofState(l10n, proof.status?.json).$2,
                ),
                onTap: proof.status?.json == ProofStatus.available ? () => onDownload(proof) : null,
              ),
          ],
        ),
        if (claim.id != null) AuditTimeline(resourceId: claim.id!, title: claim.number ?? ''),
      ],
    );
  }
}
