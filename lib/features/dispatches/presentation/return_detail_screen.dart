import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/audit_summary.dart';
import '../../../core/api/generated/models/credit_view.dart';
import '../../../core/api/generated/models/return_line_view.dart';
import '../../../core/api/generated/models/return_view.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../receivables/data/receivables_repository.dart';
import '../../receivables/presentation/credit_detail_screen.dart';
import '../../receivables/presentation/credit_editor_screen.dart';
import '../../receivables/presentation/receivable_texts.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/dispatch_repository.dart';
import 'dispatch_batches.dart';
import 'dispatch_detail_screen.dart';
import 'dispatch_texts.dart';
import 'inspect_screen.dart';

/// One return: customer, dispatch, every line with what went back into
/// stock and what was written off, notes and history. A received return is
/// inspected from here. Inspecting it with a credit note needed builds the
/// credit note, shown here; one is entered by hand only when there is none
/// (returns inspected before credit notes were built).
class ReturnDetailScreen extends ConsumerWidget {
  const ReturnDetailScreen({super.key, required this.returnId});

  final String returnId;

  Future<void> _inspect(BuildContext context, WidgetRef ref, ReturnView returned) async {
    final l10n = context.l10n;
    final done = await pushPage<bool>(context, InspectScreen(returned: returned));
    if (done == null || !context.mounted) return;
    ref.invalidate(returnProvider(returnId));
    // Inspecting with a credit note needed builds one.
    ref
      ..invalidate(returnCreditNoteProvider)
      ..invalidate(unreadNotificationsProvider);
    if (returned.dispatch?.id != null) ref.invalidate(dispatchProvider(returned.dispatch!.id!));
    if (done) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(l10n.inspectDone)));
    }
  }

  /// A credit note for the returned goods, pending approval.
  Future<void> _creditNote(BuildContext context, ReturnView returned) async {
    final l10n = context.l10n;
    final created = await pushPage<CreditCreated>(
      context,
      CreditEditorScreen(
        kind: CreditKind.creditNote,
        customerId: returned.customer?.id,
        customerName: returned.customer?.name,
        returnId: returned.id,
        returnLabel: returned.number,
      ),
    );
    if (created == null || !context.mounted) return;
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.creditCreated(created.number))));
    await pushPage<void>(context, CreditDetailScreen(kind: CreditKind.creditNote, creditId: created.id));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final returned = ref.watch(returnProvider(returnId));
    final canInspect = returned.value?.status?.json == ReturnStatus.received && holds(ref, 'RETURN_RECORD');
    final needsCredit = returned.value?.creditNoteDecision?.json == CreditNoteDecision.required;
    final customerId = returned.value?.customer?.id;
    final creditNoteKey =
        needsCredit && customerId != null && (holds(ref, 'INVOICE_READ') || holds(ref, 'RECEIVABLE_ADJUST'))
        ? (customerId: customerId, returnId: returnId)
        : null;
    final creditNote = creditNoteKey == null ? null : ref.watch(returnCreditNoteProvider(creditNoteKey));
    final canCredit =
        needsCredit &&
        holds(ref, 'RECEIVABLE_ADJUST') &&
        creditNote != null &&
        creditNote.hasValue &&
        creditNote.value == null;
    final dispatchId = returned.value?.dispatch?.id;
    return Scaffold(
      appBar: AppBar(title: Text(returnTitle(l10n, returned.value?.number))),
      body: switch (returned) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(returnProvider(returnId).future),
          child: _ReturnBody(
            returned: value,
            creditNote: creditNote?.value,
            onOpenCreditNote: creditNote?.value?.id == null
                ? null
                : () async {
                    await pushPage<void>(
                      context,
                      CreditDetailScreen(kind: CreditKind.creditNote, creditId: creditNote!.value!.id!),
                    );
                    if (creditNoteKey != null) ref.invalidate(returnCreditNoteProvider(creditNoteKey));
                  },
            onOpenDispatch: dispatchId != null && holds(ref, 'DISPATCH_READ')
                ? () => pushPage<void>(context, DispatchDetailScreen(dispatchId: dispatchId))
                : null,
          ),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(returnProvider(returnId))),
        _ => const LoadingView(),
      },
      bottomNavigationBar: canInspect || canCredit
          ? SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: Wrap(
                  alignment: WrapAlignment.end,
                  spacing: 8,
                  children: [
                    if (canCredit)
                      OutlinedButton(
                        onPressed: () => _creditNote(context, returned.value!),
                        child: Text(l10n.creditNoteNew),
                      ),
                    if (canInspect)
                      FilledButton(
                        onPressed: () => _inspect(context, ref, returned.value!),
                        child: Text(l10n.returnInspect),
                      ),
                  ],
                ),
              ),
            )
          : null,
    );
  }
}

class _ReturnBody extends StatelessWidget {
  const _ReturnBody({required this.returned, this.creditNote, this.onOpenCreditNote, this.onOpenDispatch});

  final ReturnView returned;

  /// The credit note built for (or given for) the returned goods, if any.
  final CreditView? creditNote;
  final VoidCallback? onOpenCreditNote;
  final VoidCallback? onOpenDispatch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = returned.status?.json;
    final inspected = status == ReturnStatus.inspected;
    String day(DateTime at) => LocalDate.fromDateTime(at.toLocal()).format(locale);
    return ListView(
      padding: designPagePadding,
      children: [
        if (returned.id != null) PendingSyncBanner(recordId: returned.id!),
        HeroCard(
          accent: inspected ? BrandAccent.green : BrandAccent.orange,
          icon: Icons.assignment_return,
          title: returned.customer?.name ?? '',
          meta: [returnTitle(l10n, returned.number), ?returned.godownName].join(' · '),
          status: StatusChip(label: returnStatusLabel(l10n, status), tone: returnStatusTone(status)),
        ),
        if (!inspected) ...[const SizedBox(height: 8), InfoBanner(text: l10n.returnHelp, inset: false)],
        if (returned.dispatch?.number != null) ...[
          const SizedBox(height: 12),
          DashboardRow(
            icon: Icons.local_shipping,
            accent: BrandAccent.blue,
            title: l10n.returnForDispatch(returned.dispatch!.number!),
            onTap: onOpenDispatch,
          ),
        ],
        if (creditNote case final credit?) ...[
          if (returned.dispatch?.number == null) const SizedBox(height: 12),
          DashboardRow(
            icon: Icons.rule,
            accent: BrandAccent.orange,
            title: creditTitle(l10n, CreditKind.creditNote, credit.number),
            subtitle: l10n.returnCreditNoteBuilt,
            badge: StatusChip(
              label: creditStatusLabel(l10n, credit.status?.json),
              tone: creditStatusTone(credit.status?.json),
            ),
            trailing: RowAmount(credit.amount ?? 0),
            onTap: onOpenCreditNote,
          ),
        ],
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            if (returned.receivedAt != null) DetailRow(l10n.returnStatusReceived, Text(day(returned.receivedAt!))),
            if (returned.inspectedAt != null) DetailRow(l10n.returnStatusInspected, Text(day(returned.inspectedAt!))),
            DetailRow(l10n.creditNote, Text(creditNoteLabel(l10n, returned.creditNoteDecision?.json))),
            if (returned.note != null) DetailRow(l10n.stockNote, Text(returned.note!)),
            if (returned.inspectionNote != null) DetailRow(l10n.inspectNote, Text(returned.inspectionNote!)),
          ],
        ),
        DetailSection(
          title: l10n.stockProducts,
          children: [
            for (final line in returned.lines ?? const <ReturnLineView>[]) _LineTile(line: line, inspected: inspected),
          ],
        ),
        if ((returned.history ?? const []).isNotEmpty)
          DetailSection(
            title: l10n.dispatchHistory,
            children: [
              for (final h in returned.history ?? const <AuditSummary>[])
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.history, size: 20),
                  title: Text(historyEntry(l10n, h, locale)),
                ),
            ],
          ),
      ],
    );
  }
}

class _LineTile extends StatelessWidget {
  const _LineTile({required this.line, required this.inspected});

  final ReturnLineView line;
  final bool inspected;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    String qty(String? wire, String? unit) =>
        Quantity.formatWithUnit(wire.toDecimalOrNull() ?? Decimal.zero, unit ?? '', locale: locale);
    final writtenOff = line.writtenOffQuantity.toDecimalOrNull() ?? Decimal.zero;
    final result = [
      ?line.sku,
      if (inspected)
        l10n.returnLineResult(qty(line.restockedQuantity, line.baseUnit), qty(line.writtenOffQuantity, line.baseUnit)),
      if (inspected && writtenOff > Decimal.zero && line.writeOffReason != null)
        writeOffReasonLabel(l10n, line.writeOffReason!.json),
    ];
    return ListTile(
      title: Text(line.productName ?? line.sku ?? ''),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (result.isNotEmpty) Text(result.join('\n')),
          ReturnLineBatches(batches: line.batches, unit: line.baseUnit, inspected: inspected),
        ],
      ),
      isThreeLine: result.length > 1,
      trailing: Text(qty(line.quantity, line.unit), style: Theme.of(context).textTheme.titleSmall),
    );
  }
}
