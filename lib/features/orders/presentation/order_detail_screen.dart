import 'package:decimal/decimal.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/cancellation_line_view.dart';
import '../../../core/api/generated/models/order_cancellation_view.dart';
import '../../../core/api/generated/models/order_charge_view.dart';
import '../../../core/api/generated/models/order_dispatch_ref.dart';
import '../../../core/api/generated/models/order_line_view.dart';
import '../../../core/api/generated/models/order_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../dispatches/presentation/dispatch_detail_screen.dart';
import '../../dispatches/presentation/dispatch_texts.dart';
import '../../dispatches/presentation/dispatches_screen.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/order_repository.dart';
import 'order_editor_screen.dart';
import 'order_quantities_screen.dart';
import 'order_texts.dart';
import 'sales_summary.dart';

/// One order: customer, godown, dates, every line with what was dispatched,
/// cancelled and is left, totals, cancellations and dispatches. The actions
/// follow the status and the member's permissions.
class OrderDetailScreen extends ConsumerStatefulWidget {
  const OrderDetailScreen({super.key, required this.orderId});

  final String orderId;

  @override
  ConsumerState<OrderDetailScreen> createState() => _OrderDetailScreenState();
}

class _OrderDetailScreenState extends ConsumerState<OrderDetailScreen> {
  final _confirmKey = CommandKey();
  final _promiseKey = CommandKey();
  bool _busy = false;

  void _reload() => ref.invalidate(orderProvider(widget.orderId));

  void _snack(String message) => ScaffoldMessenger.of(context)
    ..hideCurrentSnackBar()
    ..showSnackBar(SnackBar(content: Text(message)));

  Future<void> _showFailure(Object error) async {
    final l10n = context.l10n;
    final failure = AppFailure.from(error);
    // Someone else changed it meanwhile: show the order as it is now.
    if (failure.code == ErrorCodes.versionConflict) _reload();
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        content: Text(failureMessage(l10n, failure)),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
      ),
    );
  }

  Future<void> _edit(OrderView order) async {
    final saved = await pushPage<bool>(context, OrderEditorScreen(order: order));
    if (saved != null) _reload();
  }

  Future<void> _confirm(OrderView order) async {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final unpriced = [
      for (final l in order.lines ?? const <OrderLineView>[])
        if (l.effectiveUnitPrice == null) l.productName ?? l.sku ?? '',
    ];
    if (unpriced.isNotEmpty) {
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          title: Text(l10n.orderNeedsPriceTitle),
          content: Text(l10n.orderNeedsPrice(unpriced.join(', '))),
          actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
        ),
      );
      return;
    }
    final total = order.totals?.total;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.orderConfirmTitle),
        content: Text(
          l10n.orderConfirmBody(order.customer?.name ?? '', total == null ? '' : Money.format(total, locale: locale)),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.orderConfirm)),
        ],
      ),
    );
    if (!(confirmed ?? false) || !mounted) return;
    setState(() => _busy = true);
    try {
      final result = await ref.read(orderRepositoryProvider).confirm(order, _confirmKey);
      _confirmKey.reset();
      _reload();
      if (mounted) _snack(l10n.orderConfirmed(result.number ?? ''));
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _confirmKey.reset();
      if (mounted) {
        setState(() => _busy = false);
        await _showFailure(error);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _quantities(OrderView order, OrderQuantitiesMode mode) async {
    final l10n = context.l10n;
    final done = await pushPage<bool>(context, OrderQuantitiesScreen(order: order, mode: mode));
    if (!(done ?? false) || !mounted) return;
    _reload();
    _snack(mode == OrderQuantitiesMode.dispatch ? l10n.orderDispatchCreated : l10n.orderCancelled);
  }

  Future<void> _changePromise(OrderView order) async {
    final l10n = context.l10n;
    final result = await showDialog<(LocalDate?, String)>(
      context: context,
      builder: (context) => _PromiseDialog(order: order),
    );
    if (result == null || !mounted) return;
    final (promised, note) = result;
    setState(() => _busy = true);
    try {
      await ref
          .read(orderRepositoryProvider)
          .updatePromise(order, promised, note.trim().isEmpty ? null : note.trim(), _promiseKey);
      _promiseKey.reset();
      _reload();
      if (mounted) _snack(l10n.orderSaved);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _promiseKey.reset();
      if (mounted) {
        setState(() => _busy = false);
        await _showFailure(error);
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final order = ref.watch(orderProvider(widget.orderId));
    return Scaffold(
      appBar: AppBar(title: Text(orderTitle(l10n, order.value?.number))),
      body: switch (order) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(orderProvider(widget.orderId).future),
          child: _OrderBody(
            order: value,
            onOpenDispatch: holds(ref, 'DISPATCH_READ')
                ? (id) async {
                    await pushPage<void>(context, DispatchDetailScreen(dispatchId: id));
                    _reload();
                  }
                : null,
          ),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: switch (order) {
        AsyncData(:final value) => _actions(value),
        _ => null,
      },
    );
  }

  Widget? _actions(OrderView order) {
    final l10n = context.l10n;
    final status = order.status?.json;
    final buttons = <Widget>[
      if (status == OrderStatus.draft) ...[
        if (holds(ref, 'ORDER_CANCEL'))
          TextButton(
            onPressed: _busy ? null : () => _quantities(order, OrderQuantitiesMode.cancel),
            child: Text(l10n.orderCancelDraftTitle),
          ),
        if (holds(ref, 'ORDER_EDIT'))
          OutlinedButton(onPressed: _busy ? null : () => _edit(order), child: Text(l10n.orderEdit)),
        if (holds(ref, 'ORDER_CONFIRM'))
          FilledButton(onPressed: _busy ? null : () => _confirm(order), child: Text(l10n.orderConfirm)),
      ],
      if (OrderStatus.isOpen(status)) ...[
        if (holds(ref, 'ORDER_CANCEL'))
          TextButton(
            onPressed: _busy ? null : () => _quantities(order, OrderQuantitiesMode.cancel),
            child: Text(l10n.orderCancelTitle),
          ),
        if (holds(ref, 'ORDER_EDIT'))
          OutlinedButton(onPressed: _busy ? null : () => _changePromise(order), child: Text(l10n.orderChangePromise)),
        if (holds(ref, 'DISPATCH_CREATE'))
          FilledButton(
            onPressed: _busy ? null : () => _quantities(order, OrderQuantitiesMode.dispatch),
            child: Text(l10n.orderDispatchAction),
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

class _OrderBody extends StatelessWidget {
  const _OrderBody({required this.order, this.onOpenDispatch});

  final OrderView order;
  final ValueChanged<String>? onOpenDispatch;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = order.status?.json;
    final requested = LocalDate.tryParse(order.requestedDate);
    final promised = LocalDate.tryParse(order.promisedDate);
    final draft = status == OrderStatus.draft;
    final lines = order.lines ?? const <OrderLineView>[];
    final lineNames = {for (final l in lines) l.id: l.productName ?? l.sku ?? ''};
    final totals = order.totals;

    return ListView(
      padding: designPagePadding,
      children: [
        if (order.id != null) PendingSyncBanner(recordId: order.id!),
        HeroCard(
          accent: orderStyle(status).$1,
          icon: orderStyle(status).$2,
          title: order.customer?.name ?? '',
          meta: [orderTitle(l10n, order.number), ?order.godownName].join(' · '),
          value: totals == null ? null : MoneyText(totals.total ?? 0),
          status: StatusChip(label: orderStatusLabel(l10n, status), tone: orderStatusTone(status)),
        ),
        if (draft) ...[const SizedBox(height: 8), InfoBanner(text: l10n.orderDraftNote, inset: false)],
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            if (requested != null) DetailRow(l10n.orderRequestedDate, Text(requested.format(locale))),
            DetailRow(l10n.orderPromisedDate, Text(promised?.format(locale) ?? l10n.orderNoDate)),
            if (order.note != null) DetailRow(l10n.stockNote, Text(order.note!)),
          ],
        ),
        DetailSection(
          title: l10n.stockProducts,
          children: [
            for (final line in lines) _LineTile(line: line, showProgress: !draft),
            for (final charge in order.charges ?? const <OrderChargeView>[])
              ListTile(dense: true, title: Text(charge.label ?? ''), trailing: MoneyText(charge.amount ?? 0)),
          ],
        ),
        DetailSection(
          title: l10n.orderTotals,
          children: [
            if (totals == null)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16),
                child: Text(l10n.orderTotalUnknown, style: theme.textTheme.bodySmall),
              )
            else ...[
              DetailRow(l10n.orderAmount, MoneyText(totals.amount ?? 0)),
              if ((totals.discount ?? 0) != 0) DetailRow(l10n.orderDiscount, MoneyText(-(totals.discount ?? 0))),
              if ((totals.tax ?? 0) != 0) DetailRow(l10n.orderTax, MoneyText(totals.tax ?? 0)),
              if ((totals.charges ?? 0) != 0) DetailRow(l10n.orderCharges, MoneyText(totals.charges ?? 0)),
              DetailRow(
                l10n.orderTotal,
                MoneyText(totals.total ?? 0, style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
              ),
            ],
          ],
        ),
        if ((order.cancellations ?? const []).isNotEmpty)
          DetailSection(
            title: l10n.orderCancellations,
            children: [
              for (final c in order.cancellations ?? const <OrderCancellationView>[])
                ListTile(
                  leading: const Icon(Icons.block),
                  title: Text(orderCancelReasonLabel(l10n, c.reason?.json)),
                  subtitle: Text(
                    [
                      if (c.cancelledAt != null) LocalDate.fromDateTime(c.cancelledAt!.toLocal()).format(locale),
                      for (final l in c.lines ?? const <CancellationLineView>[])
                        l10n.stockReviewLine(
                          Quantity.formatWithUnit(
                            l.quantity.toDecimalOrNull() ?? Decimal.zero,
                            l.unit ?? '',
                            locale: locale,
                          ),
                          lineNames[l.orderLineId] ?? '',
                        ),
                      ?c.note,
                    ].join('\n'),
                  ),
                ),
            ],
          ),
        if ((order.dispatches ?? const []).isNotEmpty) ...[
          DashboardSectionTitle(l10n.orderDispatches),
          for (final d in order.dispatches ?? const <OrderDispatchRef>[])
            DashboardRow(
              icon: Icons.local_shipping,
              accent: dispatchAccent(d.status),
              title: d.number ?? l10n.orderDispatchDraft,
              subtitle: d.createdAt == null ? null : LocalDate.fromDateTime(d.createdAt!.toLocal()).format(locale),
              badge: StatusChip(label: dispatchStatusLabel(l10n, d.status), tone: dispatchStatusTone(d.status)),
              onTap: onOpenDispatch == null || d.id == null ? null : () => onOpenDispatch!(d.id!),
            ),
        ],
        if (order.id != null) AuditTimeline(resourceId: order.id!, title: orderTitle(l10n, order.number)),
      ],
    );
  }
}

class _LineTile extends StatelessWidget {
  const _LineTile({required this.line, required this.showProgress});

  final OrderLineView line;
  final bool showProgress;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    String qty(String? wire, String? unit) =>
        Quantity.formatWithUnit(wire.toDecimalOrNull() ?? Decimal.zero, unit ?? '', locale: locale);
    final price = line.effectiveUnitPrice;
    final discount = line.discountPercent.toDecimalOrNull();
    final tax = line.taxRate.toDecimalOrNull();
    final pricing = [
      [?line.sku, qty(line.quantity, line.unit)].join(' · '),
      if (price != null) l10n.orderAtPrice(Money.format(price, locale: locale)),
      if (discount != null && discount != Decimal.zero) l10n.orderLineDiscount(discount.toString()),
      if (tax != null && tax != Decimal.zero) l10n.orderLineTax(tax.toString()),
    ].join(' · ');
    final progress = l10n.orderLineProgress(
      qty(line.dispatchedQuantity, line.baseUnit),
      qty(line.cancelledQuantity, line.baseUnit),
      qty(line.remainingQuantity, line.baseUnit),
    );
    return ListTile(
      title: Text(line.productName ?? line.sku ?? ''),
      subtitle: Text(showProgress ? '$pricing\n$progress' : pricing),
      isThreeLine: showProgress,
      trailing: line.total == null
          ? Text(l10n.orderNoPrice, style: TextStyle(color: theme.colorScheme.error))
          : MoneyText(line.total!, style: theme.textTheme.titleSmall),
    );
  }
}

/// Asks for the promised date and the note, the only things that may change
/// once an order is confirmed.
class _PromiseDialog extends StatefulWidget {
  const _PromiseDialog({required this.order});

  final OrderView order;

  @override
  State<_PromiseDialog> createState() => _PromiseDialogState();
}

class _PromiseDialogState extends State<_PromiseDialog> {
  late LocalDate? _promised = LocalDate.tryParse(widget.order.promisedDate);
  late final _note = TextEditingController(text: widget.order.note ?? '');

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _pick() async {
    final start = _promised ?? LocalDate.tryParse(widget.order.requestedDate) ?? LocalDate.fromDateTime(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(start.year, start.month, start.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(start.year + 2, 12, 31),
    );
    if (picked != null) setState(() => _promised = LocalDate.fromDateTime(picked));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return AlertDialog(
      title: Text(l10n.orderChangePromise),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.orderPromisedDate),
            subtitle: Text(_promised?.format(locale) ?? l10n.orderNoDate),
            onTap: _pick,
            trailing: _promised == null
                ? const Icon(Icons.calendar_today_outlined)
                : IconButton(icon: const Icon(Icons.clear), onPressed: () => setState(() => _promised = null)),
          ),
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
        FilledButton(onPressed: () => Navigator.of(context).pop((_promised, _note.text)), child: Text(l10n.commonSave)),
      ],
    );
  }
}
