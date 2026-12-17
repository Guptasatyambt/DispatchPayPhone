import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/clients/m06_sales_orders_client.dart';
import '../../../core/api/generated/models/create_order_request.dart';
import '../../../core/api/generated/models/dispatch_draft_request.dart';
import '../../../core/api/generated/models/dispatch_view.dart';
import '../../../core/api/generated/models/order_cancel_request.dart';
import '../../../core/api/generated/models/order_charge_request.dart';
import '../../../core/api/generated/models/order_confirm_request.dart';
import '../../../core/api/generated/models/order_line_request.dart';
import '../../../core/api/generated/models/order_line_view.dart';
import '../../../core/api/generated/models/order_summary.dart';
import '../../../core/api/generated/models/order_view.dart';
import '../../../core/api/generated/models/quantity_request.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/quantity.dart';
import '../../../core/sync/offline_reader.dart';
import '../../../core/sync/sync_store.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';

/// Order statuses, as the backend names them.
abstract final class OrderStatus {
  static const draft = 'DRAFT';
  static const confirmed = 'CONFIRMED';
  static const partiallyDispatched = 'PARTIALLY_DISPATCHED';
  static const fulfilled = 'FULFILLED';
  static const cancelled = 'CANCELLED';

  static const all = [draft, confirmed, partiallyDispatched, fulfilled, cancelled];

  /// Confirmed and not yet finished: quantities can still be dispatched or cancelled.
  static bool isOpen(String? status) => status == confirmed || status == partiallyDispatched;
}

/// Why an order (or part of it) was cancelled. [other] needs a note.
abstract final class OrderCancelReason {
  static const customerRequest = 'CUSTOMER_REQUEST';
  static const outOfStock = 'OUT_OF_STOCK';
  static const duplicate = 'DUPLICATE';
  static const pricing = 'PRICING';
  static const other = 'OTHER';

  static const all = [customerRequest, outOfStock, duplicate, pricing, other];
}

/// Most lines and charges one order may carry.
const maxOrderLines = 100;
const maxOrderCharges = 10;

/// One product line of an order being written.
class OrderLineDraft {
  const OrderLineDraft({
    required this.productId,
    required this.productName,
    required this.sku,
    required this.baseUnit,
    required this.quantity,
    this.unit,
    this.unitPrice,
    this.discountPercent,
    this.taxRate,
  });

  factory OrderLineDraft.fromView(OrderLineView line) => OrderLineDraft(
    productId: line.productId!,
    productName: line.productName ?? '',
    sku: line.sku ?? '',
    baseUnit: line.baseUnit ?? '',
    quantity: line.quantity.toDecimalOrNull() ?? Decimal.one,
    unit: line.unit == line.baseUnit ? null : line.unit,
    unitPrice: line.unitPrice,
    discountPercent: line.discountPercent.toDecimalOrNull(),
    taxRate: line.taxRate.toDecimalOrNull(),
  );

  final String productId;
  final String productName;
  final String sku;
  final String baseUnit;
  final Decimal quantity;

  /// Null for the product's base unit.
  final String? unit;

  /// Paise per [unit]; null to use the product's price at confirmation.
  final int? unitPrice;

  /// Percent, e.g. 10 for 10 %.
  final Decimal? discountPercent;
  final Decimal? taxRate;

  OrderLineRequest toRequest() => OrderLineRequest(
    productId: productId,
    quantity: quantity.toWire(),
    unit: unit,
    unitPrice: unitPrice,
    discountPercent: discountPercent?.toWire(),
    taxRate: taxRate?.toWire(),
  );
}

/// An untaxed extra such as freight, in paise.
class OrderChargeDraft {
  const OrderChargeDraft({required this.label, required this.amount});

  final String label;
  final int amount;

  OrderChargeRequest toRequest() => OrderChargeRequest(label: label, amount: amount);
}

/// Everything the order editor sends: a new draft, or a draft's new content.
class OrderDraft {
  const OrderDraft({
    required this.customerId,
    required this.godownId,
    required this.requestedDate,
    required this.lines,
    this.promisedDate,
    this.note,
    this.charges = const [],
  });

  final String customerId;
  final String godownId;
  final LocalDate requestedDate;
  final LocalDate? promisedDate;
  final String? note;
  final List<OrderLineDraft> lines;
  final List<OrderChargeDraft> charges;

  CreateOrderRequest toRequest() => CreateOrderRequest(
    customerId: customerId,
    godownId: godownId,
    requestedDate: requestedDate.toWire(),
    promisedDate: promisedDate?.toWire(),
    note: note,
    lines: [for (final l in lines) l.toRequest()],
    charges: [for (final c in charges) c.toRequest()],
  );
}

/// [base] (in the base unit) in a line's unit of [factor] base units, when
/// it is a quantity the backend accepts (at most 6 decimals); null otherwise.
Decimal? inLineUnit(Decimal base, Decimal factor) {
  if (factor == Decimal.zero) return null;
  final rational = base / factor;
  if (!rational.hasFinitePrecision) return null;
  final value = rational.toDecimal();
  return value.scale <= Quantity.maxFractionDigits ? value : null;
}

/// Sales orders (backend module M06): drafts, confirmation with the credit
/// check, cancelling what remains and drafting dispatches. Commands carry an
/// `Idempotency-Key`; changes carry the order's `version`, so an edit based
/// on an outdated order is refused instead of overwriting another.
class OrderRepository {
  OrderRepository(this._api, {OfflineReader? offline}) : _offline = offline;

  final M06SalesOrdersClient _api;

  /// Reads from the phone's copy when the server can't be reached.
  final OfflineReader? _offline;

  Future<T> _read<T>(Future<T> Function() fetch, Future<T?> Function(OfflineStore store) local) =>
      _offline?.read(fetch, local) ?? fetch();

  static const pageSize = 30;

  Future<PageChunk<OrderSummary>> orders(String? next, {List<String>? statuses, String? query}) => _read(
    () async {
      final q = query?.trim();
      final result = await _api.orderList(
        size: pageSize,
        cursor: next,
        status: statuses == null || statuses.isEmpty ? null : [statuses.join(',')],
        q: q == null || q.isEmpty ? null : q,
      );
      return PageChunk.fromCursor(result.items ?? const [], nextCursor: result.nextCursor);
    },
    (store) async => localPage([
      for (final o in newestFirst(await store.all(SyncType.order), 'createdAt'))
        if ((statuses == null || statuses.isEmpty || statuses.contains(o['status'])) &&
            matchesQuery(query, [o['number'], nameOf(o['customer'])]))
          orderSummaryOf(o),
    ]),
  );

  Future<OrderView> order(String id) => _read(
    () => _api.orderGet(id: id),
    (store) async => switch (await store.one(SyncType.order, id)) {
      final json? => OrderView.fromJson(json),
      null => null,
    },
  );

  Future<OrderView> create(OrderDraft draft, CommandKey key) async {
    final store = await _offline?.queueStore();
    if (store != null) {
      // Offline: the app chooses the id, so later actions can refer to it.
      final id = newClientId();
      final local = await _localOrder(store, id, draft);
      await store.queue(
        type: SyncCommandType.orderDraftCreate,
        payload: {...draft.toRequest().toJson(), 'id': id},
        target: (SyncType.order, id),
        local: local,
        label: nameOf(local['customer'])?.toString() ?? '',
      );
      _offline!.queued();
      return OrderView.fromJson(local);
    }
    final body = draft.toRequest();
    return _api.orderCreate(body: body, idempotencyKey: key.keyFor(['order', body.toJson()]));
  }

  /// The order as the phone shows it until the server has it: a draft with
  /// the customer's and godown's names from the phone's copy, no number and
  /// no totals (the server prices it).
  Future<Map<String, Object?>> _localOrder(
    OfflineStore store,
    String id,
    OrderDraft draft, {
    Map<String, Object?>? base,
  }) async {
    final customer = await store.one(SyncType.customer, draft.customerId);
    final godown = await store.one(SyncType.godown, draft.godownId);
    final now = store.now().toUtc().toIso8601String();
    return {
      ...?base,
      'id': id,
      'status': OrderStatus.draft,
      'customer': {'id': draft.customerId, 'name': customer?['name'] ?? nameOf(base?['customer'])},
      'godownId': draft.godownId,
      'godownName': godown?['name'] ?? base?['godownName'],
      'requestedDate': draft.requestedDate.toWire(),
      'promisedDate': draft.promisedDate?.toWire(),
      'note': draft.note,
      'lines': [
        for (final (i, l) in draft.lines.indexed)
          {
            'id': 'local-${i + 1}',
            'line': i + 1,
            'productId': l.productId,
            'productName': l.productName,
            'sku': l.sku,
            'baseUnit': l.baseUnit,
            'quantity': l.quantity.toWire(),
            'unit': l.unit ?? l.baseUnit,
            'unitPrice': l.unitPrice,
            'discountPercent': l.discountPercent?.toWire(),
            'taxRate': l.taxRate?.toWire(),
            'dispatchedQuantity': '0',
            'cancelledQuantity': '0',
            'remainingQuantity': l.quantity.toWire(),
          },
      ],
      'charges': [
        for (final c in draft.charges) {'label': c.label, 'amount': c.amount},
      ],
      'totals': null,
      'version': base == null ? 0 : ((base['version'] as num?)?.toInt() ?? 0) + 1,
      'createdAt': base?['createdAt'] ?? now,
      'updatedAt': now,
    };
  }

  /// Replaces a draft's content; lines and charges replace the whole list.
  Future<OrderView> updateDraft(OrderView order, OrderDraft draft, CommandKey key) async {
    final store = await _offline?.queueStore();
    if (store != null) {
      final request = draft.toRequest();
      final local = await _localOrder(store, order.id!, draft, base: jsonOf(order.toJson()));
      await store.queue(
        type: SyncCommandType.orderDraftUpdate,
        payload: {
          'orderId': order.id,
          'customerId': request.customerId,
          'godownId': request.godownId,
          'requestedDate': request.requestedDate,
          'promisedDate': request.promisedDate,
          'note': request.note,
          'lines': [for (final l in request.lines) l.toJson()],
          'charges': [for (final c in request.charges ?? const <OrderChargeRequest>[]) c.toJson()],
        },
        expectedVersion: order.version,
        target: (SyncType.order, order.id!),
        local: local,
        label: nameOf(local['customer'])?.toString() ?? '',
      );
      _offline!.queued();
      return OrderView.fromJson(local);
    }
    final request = draft.toRequest();
    final body = <String, Object?>{
      'customerId': request.customerId,
      'godownId': request.godownId,
      'requestedDate': request.requestedDate,
      'promisedDate': request.promisedDate,
      'note': request.note,
      'lines': [for (final l in request.lines) l.toJson()],
      'charges': [for (final c in request.charges ?? const <OrderChargeRequest>[]) c.toJson()],
      'version': order.version,
    };
    return _api.orderUpdate(id: order.id!, body: body, idempotencyKey: key.keyFor(['order', order.id, body]));
  }

  /// After confirmation only the promised date and the note may change.
  Future<OrderView> updatePromise(OrderView order, LocalDate? promisedDate, String? note, CommandKey key) {
    final body = <String, Object?>{
      if (promisedDate?.toWire() != order.promisedDate) 'promisedDate': promisedDate?.toWire(),
      if (note != order.note) 'note': note,
      'version': order.version,
    };
    return _api.orderUpdate(id: order.id!, body: body, idempotencyKey: key.keyFor(['order', order.id, body]));
  }

  /// Prices every line, checks the customer's credit and numbers the order.
  Future<OrderView> confirm(OrderView order, CommandKey key) {
    final body = OrderConfirmRequest(version: order.version!);
    return _api.orderConfirm(
      id: order.id!,
      body: body,
      idempotencyKey: key.keyFor(['confirm', order.id, body.toJson()]),
    );
  }

  /// Cancels [quantities] (by order line id, in each line's unit), or
  /// everything remaining when null, which is the only choice for a draft.
  Future<OrderView> cancel(
    OrderView order, {
    required String reason,
    String? note,
    Map<String, Decimal>? quantities,
    required CommandKey key,
  }) {
    final body = OrderCancelRequest(
      reason: reason,
      note: _blankToNull(note),
      lines: quantities == null
          ? null
          : [for (final e in quantities.entries) QuantityRequest(orderLineId: e.key, quantity: e.value.toWire())],
    );
    return _api.orderCancel(id: order.id!, body: body, idempotencyKey: key.keyFor(['cancel', order.id, body.toJson()]));
  }

  /// Drafts a dispatch of [quantities] (by order line id, in each line's
  /// unit), or of everything remaining when null. No stock moves yet.
  Future<DispatchView> draftDispatch(
    OrderView order, {
    Map<String, Decimal>? quantities,
    String? note,
    required CommandKey key,
  }) async {
    final store = await _offline?.queueStore();
    if (store != null) return _draftDispatchOffline(store, order, quantities, _blankToNull(note));
    final body = DispatchDraftRequest(
      note: _blankToNull(note),
      lines: quantities == null
          ? null
          : [for (final e in quantities.entries) QuantityRequest(orderLineId: e.key, quantity: e.value.toWire())],
    );
    return _api.orderCreateDispatchDraft(
      id: order.id!,
      body: body,
      idempotencyKey: key.keyFor(['dispatch', order.id, body.toJson()]),
    );
  }

  /// Offline, an order's dispatch goes as `DISPATCH_DRAFT_CREATE` with the
  /// order's id; everything remaining when [quantities] is null.
  Future<DispatchView> _draftDispatchOffline(
    OfflineStore store,
    OrderView order,
    Map<String, Decimal>? quantities,
    String? note,
  ) async {
    final id = newClientId();
    final lines = [
      for (final l in order.lines ?? const <OrderLineView>[])
        if (quantities == null
            ? (l.remainingQuantity.toDecimalOrNull() ?? Decimal.zero) > Decimal.zero
            : quantities.containsKey(l.id))
          (line: l, quantity: quantities?[l.id] ?? l.remainingQuantity.toDecimalOrNull()!),
    ];
    final now = store.now().toUtc().toIso8601String();
    final local = <String, Object?>{
      'id': id,
      'status': 'DRAFT',
      'orderId': order.id,
      'orderNumber': order.number,
      'customer': jsonOf(order.customer?.toJson()),
      'godownId': order.godownId,
      'godownName': order.godownName,
      'note': note,
      'lines': [
        for (final (i, e) in lines.indexed)
          {
            'id': 'local-${i + 1}',
            'line': i + 1,
            'orderLineId': e.line.id,
            'productId': e.line.productId,
            'productName': e.line.productName,
            'sku': e.line.sku,
            'baseUnit': e.line.baseUnit,
            'unit': e.line.unit,
            'quantity': e.quantity.toWire(),
          },
      ],
      'version': 0,
      'createdAt': now,
      'updatedAt': now,
    };
    await store.queue(
      type: SyncCommandType.dispatchDraftCreate,
      payload: {
        'id': id,
        'orderId': order.id,
        'note': note,
        'lines': [
          for (final e in lines) {'orderLineId': e.line.id, 'quantity': e.quantity.toWire()},
        ],
      },
      target: (SyncType.dispatch, id),
      local: local,
      label: order.number ?? order.customer?.name ?? '',
    );
    _offline!.queued();
    return DispatchView.fromJson(local);
  }

  static String? _blankToNull(String? text) {
    final trimmed = text?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => OrderRepository(ref.watch(apiProvider).m06SalesOrders, offline: ref.watch(offlineReaderProvider)),
);

/// A list row for a cached order (as `GET /v1/orders/{id}` returns it).
OrderSummary orderSummaryOf(Map<String, Object?> order) => OrderSummary.fromJson({
  ...order,
  'lineCount': (order['lines'] as List?)?.length ?? 0,
  'total': (order['totals'] as Map?)?['total'],
});

/// One order, reloaded for each business (never another tenant's).
final orderProvider = FutureProvider.family<OrderView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(orderRepositoryProvider).order(id);
}, retry: noAutomaticRetry);
