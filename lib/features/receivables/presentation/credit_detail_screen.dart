import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/credit_line_view.dart';
import '../../../core/api/generated/models/credit_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../dispatches/presentation/return_detail_screen.dart';
import '../../master_data/presentation/common.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../payments/presentation/claims_screen.dart';
import '../data/receivables_repository.dart';
import 'invoice_detail_screen.dart';
import 'receivable_texts.dart';
import 'reprice_credit_screen.dart';

/// One credit note or adjustment: what it is for, how much, and the
/// decision. A pending one is approved or rejected here, by someone other
/// than its creator unless they are the owner. A pending credit note built
/// from a return shows the returned goods, whose prices can still change.
class CreditDetailScreen extends ConsumerStatefulWidget {
  const CreditDetailScreen({super.key, required this.kind, required this.creditId});

  final CreditKind kind;
  final String creditId;

  @override
  ConsumerState<CreditDetailScreen> createState() => _CreditDetailScreenState();
}

class _CreditDetailScreenState extends ConsumerState<CreditDetailScreen> {
  final _key = CommandKey();
  bool _busy = false;

  (CreditKind, String) get _id => (widget.kind, widget.creditId);

  void _reload() => ref.invalidate(creditProvider(_id));

  Future<void> _decide(CreditView credit, {required bool approve}) async {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final number = creditTitle(l10n, widget.kind, credit.number);
    final note = await showDialog<String>(
      context: context,
      builder: (context) => _DecisionDialog(
        title: approve ? l10n.creditApproveTitle(number) : l10n.creditRejectTitle(number),
        body: approve
            ? l10n.creditApproveBody(credit.customer?.name ?? '', Money.format(credit.amount ?? 0, locale: locale))
            : l10n.creditRejectBody,
        action: approve ? l10n.creditApprove : l10n.creditReject,
        destructive: !approve,
      ),
    );
    if (note == null || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(receivablesRepositoryProvider).decide(credit, approve: approve, note: note, key: _key);
      _key.reset();
      _reload();
      if (credit.invoiceId != null) ref.invalidate(invoiceProvider(credit.invoiceId!));
      ref.invalidate(unreadNotificationsProvider);
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(approve ? l10n.creditApproved : l10n.creditRejected)));
      }
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.invalidApprovalState) _reload();
      setState(() => _busy = false);
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(failureMessage(l10n, failure)),
          actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
        ),
      );
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _reprice(CreditView credit) async {
    final l10n = context.l10n;
    final saved = await pushPage<CreditView>(context, RepriceCreditScreen(credit: credit));
    if (!mounted) return;
    _reload();
    if (saved == null) return;
    if (credit.invoiceId != null) ref.invalidate(invoiceProvider(credit.invoiceId!));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.creditRepriced)));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final credit = ref.watch(creditProvider(_id));
    final access = ref.watch(businessAccessProvider).value;
    final value = credit.value;
    final pending = value?.status?.json == CreditStatus.pending && holds(ref, 'RECEIVABLE_ADJUST');
    // Only the owner may approve what they created themselves.
    final ownCredit =
        value?.createdByMembershipId != null &&
        value?.createdByMembershipId == access?.membershipId &&
        !(access?.isOwner ?? false);
    return Scaffold(
      appBar: AppBar(title: Text(creditTitle(l10n, widget.kind, value?.number))),
      body: switch (credit) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(creditProvider(_id).future),
          child: _CreditBody(
            credit: value,
            kind: widget.kind,
            ownPending: pending && ownCredit,
            onReprice:
                pending && !_busy && value.source == CreditSource.returned && (value.lines ?? const []).isNotEmpty
                ? () => _reprice(value)
                : null,
            onOpenInvoice: holds(ref, 'INVOICE_READ') && value.invoiceId != null
                ? () => pushPage<void>(context, InvoiceDetailScreen(invoiceId: value.invoiceId!))
                : null,
            onOpenReturn: holds(ref, 'DISPATCH_READ') && value.returnId != null
                ? () => pushPage<void>(context, ReturnDetailScreen(returnId: value.returnId!))
                : null,
          ),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: pending && !ownCredit
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  children: [
                    OutlinedButton(
                      onPressed: _busy ? null : () => _decide(value!, approve: false),
                      child: Text(l10n.creditReject),
                    ),
                    FilledButton(
                      onPressed: _busy ? null : () => _decide(value!, approve: true),
                      child: Text(l10n.creditApprove),
                    ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}

class _CreditBody extends StatelessWidget {
  const _CreditBody({
    required this.credit,
    required this.kind,
    required this.ownPending,
    this.onOpenInvoice,
    this.onOpenReturn,
    this.onReprice,
  });

  final CreditView credit;
  final CreditKind kind;
  final bool ownPending;

  /// Changes the prices of the returned goods, while pending.
  final VoidCallback? onReprice;
  final VoidCallback? onOpenInvoice;
  final VoidCallback? onOpenReturn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = credit.status?.json;
    final date = LocalDate.tryParse(credit.date);
    String day(DateTime at) => LocalDate.fromDateTime(at.toLocal()).format(locale);
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: kind == CreditKind.adjustment ? BrandAccent.purple : BrandAccent.orange,
          icon: kind == CreditKind.adjustment ? Icons.tune : Icons.rule,
          title: credit.customer?.name ?? '',
          meta: [
            creditTitle(l10n, kind, credit.number),
            creditTypeLabel(l10n, kind, credit.type),
            if (credit.source == CreditSource.returned) l10n.creditSourceReturn,
          ].join(' · '),
          value: MoneyText(credit.amount ?? 0),
          status: StatusChip(label: creditStatusLabel(l10n, status), tone: creditStatusTone(status)),
        ),
        if (ownPending) ...[const SizedBox(height: 8), InfoBanner(text: l10n.creditOwnNeedsOther, inset: false)],
        const SizedBox(height: 12),
        DashboardRow(
          icon: Icons.description,
          accent: BrandAccent.navy,
          title: credit.invoiceNumber ?? (credit.invoiceId == null ? l10n.creditOnAccount : l10n.creditInvoice),
          onTap: onOpenInvoice,
        ),
        if (credit.returnId != null)
          DashboardRow(
            icon: Icons.assignment_return,
            accent: BrandAccent.orange,
            title: l10n.dispatchReturns,
            onTap: onOpenReturn,
          ),
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            DetailRow(l10n.orderChargeAmount, MoneyText(credit.amount ?? 0)),
            if (date != null) DetailRow(l10n.creditDate, Text(date.format(locale))),
            if (credit.note != null) DetailRow(l10n.stockNote, Text(credit.note!)),
          ],
        ),
        if ((credit.lines ?? const []).isNotEmpty) ...[
          DashboardSectionTitle(l10n.creditReturnedGoods),
          if (onReprice != null)
            Align(
              alignment: AlignmentDirectional.centerEnd,
              child: TextButton(onPressed: onReprice, child: Text(l10n.creditReprice)),
            ),
          DetailPanel(
            children: [for (final line in credit.lines ?? const <CreditLineView>[]) _CreditLineTile(line: line)],
          ),
        ],
        DetailSection(
          title: l10n.dispatchHistory,
          children: [
            if (credit.createdAt != null)
              ListTile(
                dense: true,
                leading: const Icon(Icons.history, size: 20),
                title: Text(l10n.creditCreatedOn(day(credit.createdAt!))),
              ),
            if (credit.decidedAt != null)
              ListTile(
                dense: true,
                leading: const Icon(Icons.history, size: 20),
                title: Text(l10n.historyLine(creditStatusLabel(l10n, status), day(credit.decidedAt!))),
                subtitle: credit.decisionNote == null ? null : Text(credit.decisionNote!),
              ),
          ],
        ),
        if (credit.id != null) AuditTimeline(resourceId: credit.id!, title: creditTitle(l10n, kind, credit.number)),
      ],
    );
  }
}

/// A returned line: quantity as returned, its price per the invoice line's unit, and its total.
class _CreditLineTile extends StatelessWidget {
  const _CreditLineTile({required this.line});

  final CreditLineView line;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final quantity = line.quantity.toDecimalOrNull();
    return ListTile(
      title: Text(line.productName ?? line.sku ?? ''),
      subtitle: Text(
        [
          if (quantity != null) Quantity.formatWithUnit(quantity, line.unit ?? '', locale: locale),
          if (line.unitPrice != null)
            '${l10n.orderPricePer(line.priceUnit ?? line.unit ?? '')} ${Money.format(line.unitPrice!, locale: locale)}',
        ].join(' · '),
      ),
      trailing: MoneyText(line.totalAmount ?? line.amount ?? 0),
    );
  }
}

/// Confirms a decision, with an optional note. Pops the note ('' for none).
class _DecisionDialog extends StatefulWidget {
  const _DecisionDialog({required this.title, required this.body, required this.action, required this.destructive});

  final String title;
  final String body;
  final String action;
  final bool destructive;

  @override
  State<_DecisionDialog> createState() => _DecisionDialogState();
}

class _DecisionDialogState extends State<_DecisionDialog> {
  final _note = TextEditingController();

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.body),
          TextField(
            controller: _note,
            maxLength: 500,
            maxLines: 3,
            minLines: 1,
            decoration: InputDecoration(labelText: l10n.stockNote),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonCancel)),
        FilledButton(
          style: widget.destructive
              ? FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error)
              : null,
          onPressed: () => Navigator.of(context).pop(_note.text),
          child: Text(widget.action),
        ),
      ],
    );
  }
}
