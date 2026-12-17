import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/candidate_view.dart';
import '../../../core/api/generated/models/candidate_view_rules.dart';
import '../../../core/api/generated/models/candidates_view.dart';
import '../../../core/api/generated/models/decision_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/data/audit_repository.dart';
import '../../audit/presentation/audit_texts.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/data/payments_repository.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../payments/presentation/payment_form.dart';
import '../../receivables/presentation/receivable_texts.dart';
import '../data/allocations_repository.dart';
import 'allocation_texts.dart';

/// Applies one money record (cash receipt, cheque or bank credit) to the
/// customer's open invoices: the backend's suggestions with their reasons,
/// each approved (applying it) or rejected, or a split chosen by hand. After
/// every attempt the screen reloads, so if someone else applied the same
/// money meanwhile the user sees what is really left.
class ApplyMoneyScreen extends ConsumerStatefulWidget {
  const ApplyMoneyScreen({super.key, required this.recordId});

  final String recordId;

  @override
  ConsumerState<ApplyMoneyScreen> createState() => _ApplyMoneyScreenState();
}

class _ApplyMoneyScreenState extends ConsumerState<ApplyMoneyScreen> {
  final _key = CommandKey();
  bool _busy = false;

  void _reload() {
    ref
      ..invalidate(candidatesProvider(widget.recordId))
      ..invalidate(decisionsProvider(widget.recordId))
      ..invalidate(paymentProvider(widget.recordId));
  }

  Future<void> _run(Future<Object?> Function() action, String done) async {
    setState(() => _busy = true);
    await runCommand(context, _key, action, done: done);
    if (!mounted) return;
    setState(() => _busy = false);
    _reload();
  }

  Future<void> _approve(CandidatesView record, CandidateView candidate) async {
    final l10n = context.l10n;
    final most = [candidate.outstandingAmount ?? 0, record.unappliedAmount ?? 0].reduce((a, b) => a < b ? a : b);
    final amount = await showDialog<int>(
      context: context,
      builder: (_) => _ApproveDialog(
        invoice: invoiceTitle(l10n, candidate.invoiceNumber, candidate.invoiceKind),
        suggested: candidate.suggestedAmount ?? most,
        most: most,
      ),
    );
    if (amount == null || !mounted) return;
    await _run(
      () => ref
          .read(allocationsRepositoryProvider)
          .approve(
            widget.recordId,
            candidate.invoiceId!,
            amount: amount == candidate.suggestedAmount ? null : amount,
            key: _key,
          ),
      l10n.matchApproved,
    );
  }

  Future<void> _reject(CandidateView candidate) async {
    final l10n = context.l10n;
    final reason = await showReasonDialog(
      context,
      title: l10n.matchRejectTitle,
      body: l10n.matchRejectBody(invoiceTitle(l10n, candidate.invoiceNumber, candidate.invoiceKind)),
      action: l10n.matchReject,
      fieldLabel: l10n.payReason,
    );
    if (reason == null || !mounted) return;
    await _run(
      () => ref.read(allocationsRepositoryProvider).reject(widget.recordId, candidate.invoiceId!, reason, _key),
      l10n.matchRejected,
    );
  }

  Future<void> _byHand(CandidatesView record) async {
    await pushPage<bool>(
      context,
      AllocateScreen(
        targetId: widget.recordId,
        advance: false,
        customerId: record.customer?.id,
        customerName: record.customer?.name,
        available: record.unappliedAmount ?? 0,
      ),
    );
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final candidates = ref.watch(candidatesProvider(widget.recordId));
    final canManage = holds(ref, 'ALLOCATION_MANAGE');
    final record = candidates.value;
    final open = record != null && (record.allocatable ?? false) && (record.unappliedAmount ?? 0) > 0;
    return Scaffold(
      appBar: AppBar(title: Text(record?.number ?? l10n.matchTitle)),
      body: switch (candidates) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () async => _reload(),
          child: ListView(
            padding: const EdgeInsets.only(bottom: 24),
            children: [
              _Header(record: value),
              if (!(value.allocatable ?? false))
                InfoBanner(text: l10n.matchNotAllocatable)
              else if ((value.unappliedAmount ?? 0) == 0)
                InfoBanner(text: l10n.matchAllApplied),
              if (open) ...[
                SectionHeader(l10n.matchSuggestions),
                if ((value.candidates ?? const []).isEmpty)
                  Padding(padding: const EdgeInsets.symmetric(horizontal: 16), child: Text(l10n.matchNoSuggestions)),
                for (final c in value.candidates ?? const <CandidateView>[])
                  _CandidateCard(
                    candidate: c,
                    onApprove: canManage && !_busy ? () => _approve(value, c) : null,
                    onReject: canManage && !_busy && c.rejection == null ? () => _reject(c) : null,
                  ),
              ],
              _Decisions(recordId: widget.recordId),
            ],
          ),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: open && canManage
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: OutlinedButton.icon(
                  onPressed: _busy ? null : () => _byHand(record),
                  icon: const Icon(Icons.call_split_outlined),
                  label: Text(l10n.matchByHand),
                ),
              ),
            )
          : null,
    );
  }
}

class _Header extends StatelessWidget {
  const _Header({required this.record});

  final CandidatesView record;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        ListTile(
          title: Text(record.customer?.name ?? '', style: theme.textTheme.titleLarge),
          trailing: MoneyText(record.amount ?? 0, style: theme.textTheme.titleMedium),
        ),
        DetailRow(l10n.payApplied, MoneyText(record.allocatedAmount ?? 0)),
        DetailRow(
          l10n.matchLeft,
          MoneyText(record.unappliedAmount ?? 0, style: const TextStyle(fontWeight: FontWeight.bold)),
        ),
      ],
    );
  }
}

class _CandidateCard extends StatelessWidget {
  const _CandidateCard({required this.candidate, this.onApprove, this.onReject});

  final CandidateView candidate;
  final VoidCallback? onApprove;
  final VoidCallback? onReject;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (strength, tone) = strengthState(l10n, candidate.strength?.json);
    final due = LocalDate.tryParse(candidate.dueDate)?.format(locale);
    final rejection = candidate.rejection;
    final weakOnly = candidate.strength?.json == MatchStrength.weak;
    return Card(
      margin: const EdgeInsets.fromLTRB(12, 4, 12, 4),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Expanded(
                  child: Text(
                    invoiceTitle(l10n, candidate.invoiceNumber, candidate.invoiceKind),
                    style: theme.textTheme.titleMedium,
                  ),
                ),
                StatusChip(label: strength, tone: tone),
              ],
            ),
            Text(
              [
                l10n.invoiceOutstandingShort(Money.format(candidate.outstandingAmount ?? 0, locale: locale)),
                if (due != null) l10n.matchDue(due),
              ].join(' · '),
              style: theme.textTheme.bodySmall,
            ),
            const SizedBox(height: 8),
            Wrap(
              spacing: 6,
              runSpacing: 4,
              children: [
                for (final rule in candidate.rules ?? const <CandidateViewRules>[])
                  Chip(visualDensity: VisualDensity.compact, label: Text(ruleLabel(l10n, rule.json))),
              ],
            ),
            if (weakOnly) Text(l10n.matchWeakNote, style: theme.textTheme.bodySmall),
            if (rejection != null)
              Padding(
                padding: const EdgeInsets.only(top: 4),
                child: Text(
                  l10n.matchRejectedBecause(rejection.reason ?? ''),
                  style: TextStyle(color: theme.colorScheme.error),
                ),
              ),
            const SizedBox(height: 8),
            Row(
              children: [
                Expanded(
                  child: Text(
                    l10n.matchSuggested(Money.format(candidate.suggestedAmount ?? 0, locale: locale)),
                    style: theme.textTheme.bodyMedium,
                  ),
                ),
                if (onReject != null) TextButton(onPressed: onReject, child: Text(l10n.matchReject)),
                if (onApprove != null) FilledButton(onPressed: onApprove, child: Text(l10n.matchApprove)),
              ],
            ),
          ],
        ),
      ),
    );
  }
}

class _ApproveDialog extends StatefulWidget {
  const _ApproveDialog({required this.invoice, required this.suggested, required this.most});

  final String invoice;
  final int suggested;
  final int most;

  @override
  State<_ApproveDialog> createState() => _ApproveDialogState();
}

class _ApproveDialogState extends State<_ApproveDialog> {
  late final _amount = TextEditingController(text: Money.toInputText(widget.suggested));
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final amount = Money.tryParseRupees(_amount.text);
    if (amount == null || amount <= 0) {
      setState(() => _error = l10n.creditAmountInvalid);
    } else if (amount > widget.most) {
      setState(() => _error = l10n.matchAtMost(Money.format(widget.most, locale: locale)));
    } else {
      Navigator.of(context).pop(amount);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.matchApproveTitle),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(l10n.matchApproveBody(widget.invoice)),
          const SizedBox(height: 12),
          MoneyField(controller: _amount, label: l10n.orderChargeAmount, error: _error),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonCancel)),
        FilledButton(onPressed: _submit, child: Text(l10n.matchApprove)),
      ],
    );
  }
}

/// Every decision on the money, oldest first.
class _Decisions extends ConsumerWidget {
  const _Decisions({required this.recordId});

  final String recordId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final decisions = ref.watch(decisionsProvider(recordId)).value ?? const <DecisionView>[];
    if (decisions.isEmpty) return const SizedBox.shrink();
    final self = ref.watch(businessAccessProvider).value?.membershipId;
    final names = ref.watch(memberNamesProvider).value ?? const {};
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(l10n.matchDecisions),
        for (final d in decisions)
          ListTile(
            dense: true,
            leading: Icon(
              d.decision?.json == 'APPROVED' ? Icons.check_circle_outline : Icons.block_outlined, // l10n-ignore
            ),
            title: Text(
              d.decision?.json ==
                      'APPROVED' // l10n-ignore
                  ? l10n.matchDecisionApproved(d.invoiceNumber ?? l10n.customerOpeningBalance)
                  : l10n.matchDecisionRejected(d.invoiceNumber ?? l10n.customerOpeningBalance),
            ),
            subtitle: Text(
              [
                memberLabel(l10n, d.decidedByMembershipId, self: self, names: names),
                if (d.decidedAt != null) LocalDate.fromDateTime(d.decidedAt!.toLocal()).format(locale),
                ?d.reason,
              ].join(' · '),
            ),
            trailing: d.amount == null ? null : MoneyText(d.amount!),
          ),
      ],
    );
  }
}

/// Applies money or a credit note on account to open invoices chosen by
/// hand, with what is left shown as the user splits it. Pops true once applied.
class AllocateScreen extends ConsumerStatefulWidget {
  const AllocateScreen({
    super.key,
    required this.targetId,
    required this.advance,
    required this.customerId,
    required this.customerName,
    required this.available,
  });

  /// The money record, or the advance (money or credit note on account).
  final String targetId;

  /// Whether [targetId] is an advance (`/customer-advances`).
  final bool advance;
  final String? customerId;
  final String? customerName;

  /// What is left to apply, in paise.
  final int available;

  @override
  ConsumerState<AllocateScreen> createState() => _AllocateScreenState();
}

class _AllocateScreenState extends ConsumerState<AllocateScreen> {
  final _shares = SharesController();
  final _note = TextEditingController();
  final _key = CommandKey();
  LocalDate? _on;
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _shares.dispose();
    _note.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    setState(() => _error = null);
    final shares = _shares.validate(l10n, available: widget.available);
    if (shares == null) return;
    if (shares.isEmpty) {
      setState(() => _error = l10n.allocateNothing);
      return;
    }
    setState(() => _busy = true);
    final repository = ref.read(allocationsRepositoryProvider);
    try {
      if (widget.advance) {
        await repository.allocateAdvance(widget.targetId, shares, on: _on, note: _note.text, key: _key);
      } else {
        await repository.allocatePayment(widget.targetId, shares, on: _on, note: _note.text, key: _key);
      }
      _key.reset();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.allocateDone)));
      Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = errorText(l10n, error);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    const gap = SizedBox(height: 16);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.matchByHand)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          InfoBanner(
            text: l10n.allocateHelp(widget.customerName ?? '', Money.format(widget.available, locale: locale)),
          ),
          gap,
          SharesEditor(
            controller: _shares,
            customerId: widget.customerId,
            available: widget.available,
            enabled: !_busy,
          ),
          DateTile(
            label: l10n.allocateOn,
            date: _on,
            emptyText: l10n.creditToday,
            enabled: !_busy,
            onChanged: (d) => setState(() => _on = d),
          ),
          TextField(
            controller: _note,
            enabled: !_busy,
            maxLength: 500,
            decoration: InputDecoration(labelText: l10n.stockNote),
          ),
          if (_error != null) ...[gap, Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error))],
          gap,
          BusyButton(busy: _busy, onPressed: _submit, label: l10n.allocateApply),
        ],
      ),
    );
  }
}
