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
  OrderRepository(this._api);

  final M06SalesOrdersClient _api;

  static const pageSize = 30;

  Future<PageChunk<OrderSummary>> orders(String? next, {List<String>? statuses, String? query}) async {
    final q = query?.trim();
    final result = await _api.orderList(
      size: pageSize,
      cursor: next,
      status: statuses == null || statuses.isEmpty ? null : [statuses.join(',')],
      q: q == null || q.isEmpty ? null : q,
    );
    return PageChunk.fromCursor(result.items ?? const [], nextCursor: result.nextCursor);
  }

  Future<OrderView> order(String id) => _api.orderGet(id: id);

  Future<OrderView> create(OrderDraft draft, CommandKey key) {
    final body = draft.toRequest();
    return _api.orderCreate(body: body, idempotencyKey: key.keyFor(['order', body.toJson()]));
  }

  /// Replaces a draft's content; lines and charges replace the whole list.
  Future<OrderView> updateDraft(OrderView order, OrderDraft draft, CommandKey key) {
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
  }) {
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

  static String? _blankToNull(String? text) {
    final trimmed = text?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

final orderRepositoryProvider = Provider<OrderRepository>(
  (ref) => OrderRepository(ref.watch(apiProvider).m06SalesOrders),
);

/// One order, reloaded for each business (never another tenant's).
final orderProvider = FutureProvider.family<OrderView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(orderRepositoryProvider).order(id);
}, retry: noAutomaticRetry);
