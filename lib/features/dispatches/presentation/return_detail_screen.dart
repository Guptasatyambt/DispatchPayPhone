import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/audit_summary.dart';
import '../../../core/api/generated/models/return_line_view.dart';
import '../../../core/api/generated/models/return_view.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../receivables/data/receivables_repository.dart';
import '../../receivables/presentation/credit_detail_screen.dart';
import '../../receivables/presentation/credit_editor_screen.dart';
import '../data/dispatch_repository.dart';
import 'dispatch_detail_screen.dart';
import 'dispatch_texts.dart';
import 'inspect_screen.dart';

/// One return: customer, dispatch, every line with what went back into
/// stock and what was written off, notes and history. A received return is
/// inspected from here.
class ReturnDetailScreen extends ConsumerWidget {
  const ReturnDetailScreen({super.key, required this.returnId});

  final String returnId;

  Future<void> _inspect(BuildContext context, WidgetRef ref, ReturnView returned) async {
    final l10n = context.l10n;
    final done = await pushPage<bool>(context, InspectScreen(returned: returned));
    if (done == null || !context.mounted) return;
    ref.invalidate(returnProvider(returnId));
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
    final canCredit =
        returned.value?.creditNoteDecision?.json == CreditNoteDecision.required && holds(ref, 'RECEIVABLE_ADJUST');
    final dispatchId = returned.value?.dispatch?.id;
    return Scaffold(
      appBar: AppBar(title: Text(returnTitle(l10n, returned.value?.number))),
      body: switch (returned) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(returnProvider(returnId).future),
          child: _ReturnBody(
            returned: value,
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
  const _ReturnBody({required this.returned, this.onOpenDispatch});

  final ReturnView returned;
  final VoidCallback? onOpenDispatch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = returned.status?.json;
    final inspected = status == ReturnStatus.inspected;
    String day(DateTime at) => LocalDate.fromDateTime(at.toLocal()).format(locale);
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        ListTile(
          title: Text(returned.customer?.name ?? '', style: theme.textTheme.titleLarge),
          subtitle: Text(returned.godownName ?? ''),
          trailing: StatusChip(label: returnStatusLabel(l10n, status), tone: returnStatusTone(status)),
        ),
        if (returned.dispatch?.number != null)
          ListTile(
            leading: const Icon(Icons.local_shipping_outlined),
            title: Text(l10n.returnForDispatch(returned.dispatch!.number!)),
            trailing: onOpenDispatch == null ? null : const Icon(Icons.chevron_right),
            onTap: onOpenDispatch,
          ),
        if (returned.receivedAt != null) DetailRow(l10n.returnStatusReceived, Text(day(returned.receivedAt!))),
        if (returned.inspectedAt != null) DetailRow(l10n.returnStatusInspected, Text(day(returned.inspectedAt!))),
        DetailRow(l10n.creditNote, Text(creditNoteLabel(l10n, returned.creditNoteDecision?.json))),
        if (returned.note != null) DetailRow(l10n.stockNote, Text(returned.note!)),
        if (returned.inspectionNote != null) DetailRow(l10n.inspectNote, Text(returned.inspectionNote!)),
        if (!inspected)
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text(l10n.returnHelp, style: theme.textTheme.bodySmall),
          ),
        SectionHeader(l10n.stockProducts),
        for (final line in returned.lines ?? const <ReturnLineView>[]) _LineTile(line: line, inspected: inspected),
        if ((returned.history ?? const []).isNotEmpty) ...[
          SectionHeader(l10n.dispatchHistory),
          for (final h in returned.history ?? const <AuditSummary>[])
            ListTile(
              dense: true,
              leading: const Icon(Icons.history, size: 20),
              title: Text(historyEntry(l10n, h, locale)),
            ),
        ],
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
      subtitle: result.isEmpty ? null : Text(result.join('\n')),
      isThreeLine: result.length > 1,
      trailing: Text(qty(line.quantity, line.unit), style: Theme.of(context).textTheme.titleSmall),
    );
  }
}
