import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/audit_summary.dart';
import '../../../core/api/generated/models/dispatch_expiry_warning.dart';
import '../../../core/api/generated/models/dispatch_line_view.dart';
import '../../../core/api/generated/models/dispatch_view.dart';
import '../../../core/api/generated/models/return_ref.dart';
import '../../../core/api/generated/models/reversal_line_view.dart';
import '../../../core/api/generated/models/reversal_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../notifications/data/notifications_repository.dart';
import '../../orders/presentation/order_detail_screen.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../receivables/data/receivables_repository.dart';
import '../../receivables/presentation/dispatch_invoices_section.dart';
import '../../stock/data/stock_repository.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/dispatch_repository.dart';
import 'dispatch_batches.dart';
import 'dispatch_editor_screen.dart';
import 'dispatch_quantities_screen.dart';
import 'dispatch_texts.dart';
import 'dispatches_screen.dart';
import 'return_detail_screen.dart';

/// Whether [dispatch] can still be reversed at [now]: confirmed, inside the
/// business's window and with something still with the customer.
bool canReverse(DispatchView dispatch, DateTime now) =>
    dispatch.status?.json == DispatchStatus.confirmed && !windowClosed(dispatch, now) && hasOutstanding(dispatch);

/// Whether the reversal window of a confirmed dispatch has passed.
bool windowClosed(DispatchView dispatch, DateTime now) {
  final until = dispatch.reversibleUntil;
  return until != null && !until.isAfter(now);
}

/// Whether any of the dispatched goods are neither reversed nor returned.
bool hasOutstanding(DispatchView dispatch) => (dispatch.lines ?? const <DispatchLineView>[]).any(
  (l) => (l.outstandingQuantity.toDecimalOrNull() ?? Decimal.zero) > Decimal.zero,
);

/// One dispatch: customer, godown, transport, every line with what was
/// reversed, returned and is still with the customer, cancellation,
/// reversals, returns and history. The actions follow the status and the
/// member's permissions.
class DispatchDetailScreen extends ConsumerStatefulWidget {
  const DispatchDetailScreen({super.key, required this.dispatchId});

  final String dispatchId;

  @override
  ConsumerState<DispatchDetailScreen> createState() => _DispatchDetailScreenState();
}

class _DispatchDetailScreenState extends ConsumerState<DispatchDetailScreen> {
  final _confirmKey = CommandKey();
  final _cancelKey = CommandKey();
  bool _busy = false;

  void _reload() => ref.invalidate(dispatchProvider(widget.dispatchId));

  void _snack(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _showFailure(Object error, {String? message}) async {
    final l10n = context.l10n;
    final failure = AppFailure.from(error);
    // Someone else changed it meanwhile: show the dispatch as it is now.
    if (failure.code == ErrorCodes.versionConflict || failure.code == ErrorCodes.invalidDispatchState) _reload();
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(message ?? failureMessage(l10n, failure)),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
      ),
    );
  }

  Future<void> _edit(DispatchView dispatch) async {
    final saved = await pushPage<bool>(context, DispatchEditorScreen(dispatch: dispatch));
    if (saved != null) _reload();
  }

  Future<void> _confirm(DispatchView dispatch) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => _ConfirmDialog(dispatch: dispatch, showStock: holds(ref, 'STOCK_READ')),
    );
    if (!(confirmed ?? false) || !mounted) return;
    setState(() => _busy = true);
    try {
      final result = await ref.read(dispatchRepositoryProvider).confirm(dispatch, _confirmKey);
      _confirmKey.reset();
      _reload();
      // Saved on this phone: not confirmed until it syncs.
      if (mounted && await noticeIfQueued(ref, context, dispatch.id)) return;
      // Confirming created the dispatch's invoice.
      ref
        ..invalidate(invoiceSuggestionProvider(widget.dispatchId))
        // An invoice without prices, or a dispatch not invoiced, notifies.
        ..invalidate(unreadNotificationsProvider);
      if (mounted) _snack(l10n.dispatchConfirmed(result.number ?? ''));
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _confirmKey.reset();
      if (mounted) {
        setState(() => _busy = false);
        // The godown may have enough in other batches than the chosen ones.
        final chosen = (dispatch.lines ?? const <DispatchLineView>[]).any(
          (l) => l.batches?.any((b) => b.picked ?? false) ?? false,
        );
        await _showFailure(
          error,
          message: chosen && AppFailure.from(error).code == ErrorCodes.insufficientStock
              ? l10n.dispatchBatchShort
              : null,
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _cancel(DispatchView dispatch) async {
    final l10n = context.l10n;
    final result = await showDialog<(String, String)>(context: context, builder: (context) => const _CancelDialog());
    if (result == null || !mounted) return;
    final (reason, note) = result;
    setState(() => _busy = true);
    try {
      await ref.read(dispatchRepositoryProvider).cancel(dispatch, reason: reason, note: note, key: _cancelKey);
      _cancelKey.reset();
      _reload();
      if (mounted) _snack(l10n.dispatchCancelled);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _cancelKey.reset();
      if (mounted) {
        setState(() => _busy = false);
        await _showFailure(error);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _quantities(DispatchView dispatch, DispatchQuantitiesMode mode) async {
    final l10n = context.l10n;
    final done = await pushPage<Object>(context, DispatchQuantitiesScreen(dispatch: dispatch, mode: mode));
    if (done == null || !mounted) return;
    _reload();
    if (done is String) {
      // A return was recorded: show it, ready to inspect.
      final returned = await ref.read(returnProvider(done).future).then((r) => r.number, onError: (_) => null);
      if (!mounted) return;
      _snack(l10n.returnRecorded(returned ?? ''));
      await pushPage<void>(context, ReturnDetailScreen(returnId: done));
      if (mounted) _reload();
    } else {
      _snack(l10n.dispatchReversed);
    }
  }

  Future<void> _openReturn(String id) async {
    await pushPage<void>(context, ReturnDetailScreen(returnId: id));
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final dispatch = ref.watch(dispatchProvider(widget.dispatchId));
    return Scaffold(
      appBar: AppBar(title: Text(dispatchTitle(l10n, dispatch.value?.number))),
      body: switch (dispatch) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(dispatchProvider(widget.dispatchId).future),
          child: _DispatchBody(
            dispatch: value,
            now: ref.read(clockProvider)(),
            onOpenOrder: value.orderId != null && holds(ref, 'ORDER_READ')
                ? () => pushPage<void>(context, OrderDetailScreen(orderId: value.orderId!))
                : null,
            onOpenReturn: _openReturn,
          ),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: switch (dispatch) {
        AsyncData(:final value) => _actions(value),
        _ => null,
      },
    );
  }

  Widget? _actions(DispatchView dispatch) {
    final l10n = context.l10n;
    final status = dispatch.status?.json;
    final now = ref.read(clockProvider)();
    final buttons = <Widget>[
      if (status == DispatchStatus.draft) ...[
        if (holds(ref, 'DISPATCH_CANCEL'))
          TextButton(onPressed: _busy ? null : () => _cancel(dispatch), child: Text(l10n.orderCancelAction)),
        if (holds(ref, 'DISPATCH_EDIT'))
          OutlinedButton(onPressed: _busy ? null : () => _edit(dispatch), child: Text(l10n.orderEdit)),
        if (holds(ref, 'DISPATCH_CONFIRM'))
          FilledButton(onPressed: _busy ? null : () => _confirm(dispatch), child: Text(l10n.orderConfirm)),
      ],
      if (status == DispatchStatus.confirmed) ...[
        if (holds(ref, 'DISPATCH_REVERSE') && canReverse(dispatch, now))
          OutlinedButton(
            onPressed: _busy ? null : () => _quantities(dispatch, DispatchQuantitiesMode.reverse),
            child: Text(l10n.dispatchReverse),
          ),
        if (holds(ref, 'RETURN_RECORD') && hasOutstanding(dispatch))
          FilledButton(
            onPressed: _busy ? null : () => _quantities(dispatch, DispatchQuantitiesMode.returnGoods),
            child: Text(l10n.returnRecord),
          ),
      ],
    ];
    if (buttons.isEmpty) return null;
    return SafeArea(
      child: Padding(
        padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
        child: Wrap(alignment: WrapAlignment.end, spacing: 8, runSpacing: 4, children: buttons),
      ),
    );
  }
}

class _DispatchBody extends StatelessWidget {
  const _DispatchBody({required this.dispatch, required this.now, required this.onOpenReturn, this.onOpenOrder});

  final DispatchView dispatch;
  final DateTime now;
  final VoidCallback? onOpenOrder;
  final ValueChanged<String> onOpenReturn;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = dispatch.status?.json;
    final draft = status == DispatchStatus.draft;
    final confirmed = status == DispatchStatus.confirmed;
    final lines = dispatch.lines ?? const <DispatchLineView>[];
    final lineNames = {for (final l in lines) l.id: l.productName ?? l.sku ?? ''};
    final date = LocalDate.tryParse(dispatch.dispatchDate);
    final until = dispatch.reversibleUntil;
    String day(DateTime at) => LocalDate.fromDateTime(at.toLocal()).format(locale);
    final cancellation = dispatch.cancellation;

    return ListView(
      padding: designPagePadding,
      children: [
        if (dispatch.id != null) PendingSyncBanner(recordId: dispatch.id!),
        HeroCard(
          accent: dispatchAccent(status),
          icon: Icons.local_shipping,
          solidBadge: confirmed,
          title: dispatch.customer?.name ?? '',
          meta: [dispatchTitle(l10n, dispatch.number), ?dispatch.godownName].join(' · '),
          status: StatusChip(label: dispatchStatusLabel(l10n, status), tone: dispatchStatusTone(status)),
        ),
        if (confirmed && hasOutstanding(dispatch) && until != null) ...[
          const SizedBox(height: 8),
          InfoBanner(
            text: windowClosed(dispatch, now) ? l10n.dispatchWindowClosed : l10n.dispatchReversibleUntil(day(until)),
            inset: false,
          ),
        ],
        if ((draft || confirmed) && (dispatch.warnings ?? const []).isNotEmpty) ...[
          const SizedBox(height: 8),
          InfoBanner(text: l10n.dispatchExpiryNotice, inset: false),
        ],
        if (dispatch.orderNumber != null) ...[
          const SizedBox(height: 12),
          DashboardRow(
            icon: Icons.receipt_long,
            accent: BrandAccent.purple,
            title: l10n.dispatchForOrder(dispatch.orderNumber!),
            onTap: onOpenOrder,
          ),
        ],
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            if (dispatch.orderNumber == null) DetailRow(l10n.orderDispatches, Text(l10n.dispatchDirect)),
            DetailRow(l10n.dispatchDate, Text(date?.format(locale) ?? l10n.dispatchDateDefault)),
            if (dispatch.vehicleNumber != null) DetailRow(l10n.dispatchVehicle, Text(dispatch.vehicleNumber!)),
            if (dispatch.driverName != null) DetailRow(l10n.dispatchDriver, Text(dispatch.driverName!)),
            if (dispatch.driverPhone != null) DetailRow(l10n.dispatchDriverPhone, Text(dispatch.driverPhone!)),
            if (dispatch.transportReference != null)
              DetailRow(l10n.dispatchTransportReference, Text(dispatch.transportReference!)),
            if (dispatch.note != null) DetailRow(l10n.stockNote, Text(dispatch.note!)),
          ],
        ),
        DetailSection(
          title: l10n.stockProducts,
          children: [
            for (final line in lines)
              _LineTile(
                line: line,
                draft: draft,
                showProgress: !draft && status != DispatchStatus.cancelled,
                warnings: draft || confirmed ? dispatch.warnings : null,
              ),
          ],
        ),
        DispatchInvoicesSection(dispatch: dispatch),
        if (cancellation != null)
          DetailSection(
            title: l10n.orderCancellations,
            children: [
              ListTile(
                leading: const Icon(Icons.block),
                title: Text(dispatchCancelReasonLabel(l10n, cancellation.reason?.json)),
                subtitle: Text(
                  [if (cancellation.cancelledAt != null) day(cancellation.cancelledAt!), ?cancellation.note].join('\n'),
                ),
              ),
            ],
          ),
        if ((dispatch.reversals ?? const []).isNotEmpty)
          DetailSection(
            title: l10n.dispatchReversals,
            children: [
              for (final r in dispatch.reversals ?? const <ReversalView>[])
                ListTile(
                  leading: const Icon(Icons.undo),
                  title: Text(reversalReasonLabel(l10n, r.reason?.json)),
                  subtitle: Text(
                    [
                      if (r.reversedAt != null) day(r.reversedAt!),
                      for (final l in r.lines ?? const <ReversalLineView>[])
                        l10n.stockReviewLine(
                          Quantity.formatWithUnit(
                            l.quantity.toDecimalOrNull() ?? Decimal.zero,
                            l.unit ?? '',
                            locale: locale,
                          ),
                          lineNames[l.dispatchLineId] ?? '',
                        ),
                      ?r.note,
                    ].join('\n'),
                  ),
                ),
            ],
          ),
        if ((dispatch.returns ?? const []).isNotEmpty) ...[
          DashboardSectionTitle(l10n.dispatchReturns),
          for (final r in dispatch.returns ?? const <ReturnRef>[])
            DashboardRow(
              icon: Icons.assignment_return,
              accent: r.status?.json == ReturnStatus.inspected ? BrandAccent.green : BrandAccent.orange,
              title: returnTitle(l10n, r.number),
              subtitle: r.receivedAt == null ? null : day(r.receivedAt!),
              badge: StatusChip(label: returnStatusLabel(l10n, r.status?.json), tone: returnStatusTone(r.status?.json)),
              onTap: r.id == null ? null : () => onOpenReturn(r.id!),
            ),
        ],
        if ((dispatch.history ?? const []).isNotEmpty)
          DetailSection(
            title: l10n.dispatchHistory,
            children: [
              for (final h in dispatch.history ?? const <AuditSummary>[])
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
  const _LineTile({required this.line, required this.draft, required this.showProgress, this.warnings});

  final DispatchLineView line;
  final bool draft;
  final List<DispatchExpiryWarning>? warnings;
  final bool showProgress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    String qty(String? wire, String? unit) =>
        Quantity.formatWithUnit(wire.toDecimalOrNull() ?? Decimal.zero, unit ?? '', locale: locale);
    final batches = line.batches ?? const [];
    final progress = l10n.dispatchLineProgress(
      qty(line.reversedQuantity, line.baseUnit),
      qty(line.returnedQuantity, line.baseUnit),
      qty(line.outstandingQuantity, line.baseUnit),
    );
    return ListTile(
      title: Text(line.productName ?? line.sku ?? ''),
      subtitle: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (line.sku != null) Text(line.sku!),
          if (showProgress) Text(progress),
          if (batches.isNotEmpty) ...[
            if (draft && !batches.any((b) => b.picked ?? false))
              Text(l10n.dispatchBatchesPlanned, style: Theme.of(context).textTheme.bodySmall),
            DispatchLineBatches(line: line, warnings: warnings),
          ],
        ],
      ),
      isThreeLine: showProgress && line.sku != null,
      trailing: Text(qty(line.quantity, line.unit), style: Theme.of(context).textTheme.titleSmall),
    );
  }
}

/// Shows what confirming moves: every line, and with STOCK_READ the stock in
/// the godown now and after. True to confirm.
class _ConfirmDialog extends ConsumerStatefulWidget {
  const _ConfirmDialog({required this.dispatch, required this.showStock});

  final DispatchView dispatch;
  final bool showStock;

  @override
  ConsumerState<_ConfirmDialog> createState() => _ConfirmDialogState();
}

class _ConfirmDialogState extends ConsumerState<_ConfirmDialog> {
  /// Stock in the godown by product id, in the base unit; null until loaded
  /// or when it cannot be read.
  Map<String, Decimal>? _stock;

  @override
  void initState() {
    super.initState();
    if (widget.showStock) _loadStock();
  }

  Future<void> _loadStock() async {
    final repository = ref.read(stockRepositoryProvider);
    final godownId = widget.dispatch.godownId;
    final products = {for (final l in widget.dispatch.lines ?? const <DispatchLineView>[]) ?l.productId};
    try {
      final pages = await Future.wait([
        for (final p in products) repository.balances(null, godownId: godownId, productId: p),
      ]);
      final stock = {for (final p in products) p: Decimal.zero};
      for (final page in pages) {
        for (final b in page.items) {
          if (b.productId != null && b.godownId == godownId) {
            stock[b.productId!] = b.quantity.toDecimalOrNull() ?? Decimal.zero;
          }
        }
      }
      if (mounted) setState(() => _stock = stock);
    } on Object {
      // The preview is a help only; confirming still checks the stock.
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    final lines = widget.dispatch.lines ?? const <DispatchLineView>[];
    // Stock now and after each line; lines of the same product draw on the same stock.
    final left = {...?_stock};
    final previews = <(Decimal, Decimal)?>[
      for (final line in lines)
        if (left[line.productId] case final now?)
          (now, left[line.productId!] = now - (line.baseQuantity.toDecimalOrNull() ?? Decimal.zero))
        else
          null,
    ];
    return AlertDialog(
      title: Text(l10n.dispatchConfirmTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(l10n.stockReviewGodown(widget.dispatch.godownName ?? '')),
            const SizedBox(height: 12),
            for (final (i, line) in lines.indexed) ...[
              Text(
                l10n.stockReviewLine(
                  Quantity.formatWithUnit(
                    line.quantity.toDecimalOrNull() ?? Decimal.zero,
                    line.unit ?? '',
                    locale: locale,
                  ),
                  line.productName ?? line.sku ?? '',
                ),
              ),
              if ((line.batches ?? const []).isNotEmpty)
                Padding(
                  padding: const EdgeInsets.only(left: 12),
                  child: DispatchLineBatches(line: line, warnings: widget.dispatch.warnings),
                ),
              if (previews[i] case (final now, final after))
                Padding(
                  padding: const EdgeInsets.only(left: 12, bottom: 6),
                  child: Text(
                    after < Decimal.zero
                        ? l10n.dispatchStockShort
                        : l10n.dispatchStockAfter(
                            Quantity.formatWithUnit(now, line.baseUnit ?? '', locale: locale),
                            Quantity.formatWithUnit(after, line.baseUnit ?? '', locale: locale),
                          ),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: after < Decimal.zero ? theme.colorScheme.error : null,
                    ),
                  ),
                )
              else
                const SizedBox(height: 6),
            ],
            const SizedBox(height: 8),
            Text(l10n.dispatchConfirmHelp, style: theme.textTheme.bodySmall),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
        FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.orderConfirm)),
      ],
    );
  }
}

/// Asks why a draft is cancelled, and a note (needed for Other).
class _CancelDialog extends StatefulWidget {
  const _CancelDialog();

  @override
  State<_CancelDialog> createState() => _CancelDialogState();
}

class _CancelDialogState extends State<_CancelDialog> {
  String? _reason;
  final _note = TextEditingController();
  String? _reasonError;
  String? _noteError;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  void _submit() {
    final l10n = context.l10n;
    setState(() {
      _reasonError = _reason == null ? l10n.stockReasonRequired : null;
      _noteError = _reason == DispatchCancelReason.other && _note.text.trim().isEmpty ? l10n.stockNoteRequired : null;
    });
    if (_reasonError == null && _noteError == null) Navigator.of(context).pop((_reason!, _note.text));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.dispatchCancelTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(l10n.dispatchCancelHelp, style: Theme.of(context).textTheme.bodySmall),
            const SizedBox(height: 12),
            DropdownButtonFormField<String>(
              initialValue: _reason,
              isExpanded: true,
              decoration: InputDecoration(labelText: l10n.stockReason, errorText: _reasonError),
              items: [
                for (final r in DispatchCancelReason.all)
                  DropdownMenuItem(value: r, child: Text(dispatchCancelReasonLabel(l10n, r))),
              ],
              onChanged: (r) => setState(() {
                _reason = r;
                _reasonError = null;
              }),
            ),
            TextField(
              controller: _note,
              maxLength: 500,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(
                labelText: _reason == DispatchCancelReason.other ? l10n.stockNoteNeeded : l10n.stockNote,
                errorText: _noteError,
              ),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonClose)),
        FilledButton(
          style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
          onPressed: _submit,
          child: Text(l10n.orderCancelAction),
        ),
      ],
    );
  }
}
