// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/create_order_request.dart';
import '../models/cursor_page_order_summary.dart';
import '../models/dispatch_draft_request.dart';
import '../models/dispatch_view.dart';
import '../models/order_cancel_request.dart';
import '../models/order_confirm_request.dart';
import '../models/order_view.dart';

part 'm06_sales_orders_client.g.dart';

@RestApi()
abstract class M06SalesOrdersClient {
  factory M06SalesOrdersClient(Dio dio, {String? baseUrl}) = _M06SalesOrdersClient;

  /// Lists orders, newest first, with cursor pagination.
  ///
  /// Lists orders, newest first, with cursor pagination.
  ///
  /// [status] - one or more {@link OrderStatus OrderStatus}, comma-separated or repeated.
  ///
  /// [requestedFrom] - first requested date included.
  ///
  /// [requestedTo] - last requested date included.
  ///
  /// [q] - order number prefix, ignoring case.
  ///
  /// [cursor] - <code>nextCursor</code> of the previous page.
  @GET('/v1/orders')
  Future<CursorPageOrderSummary> orderList({
    @Query('size') int? size = 20,
    @Query('status') List<String>? status,
    @Query('customerId') String? customerId,
    @Query('godownId') String? godownId,
    @Query('requestedFrom') String? requestedFrom,
    @Query('requestedTo') String? requestedTo,
    @Query('q') String? q,
    @Query('cursor') String? cursor,
  });

  /// Creates a draft order (<code>201</code>).
  ///
  /// Creates a draft order (<code>201</code>). Nothing is reserved, posted or owed until it is confirmed.
  @POST('/v1/orders')
  Future<OrderView> orderCreate({
    @Body() required CreateOrderRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns an order with its lines, charges and totals.
  ///
  /// Returns an order with its lines, charges and totals.
  @GET('/v1/orders/{id}')
  Future<OrderView> orderGet({
    @Path('id') required String id,
  });

  /// Omitted fields are left unchanged; <code>null</code> clears <code>promisedDate</code> or <code>note</code>.
  ///
  /// Omitted fields are left unchanged; <code>null</code> clears <code>promisedDate</code> or <code>note</code>.
  ///  <code>lines</code> and <code>charges</code> replace the whole list. After confirmation only.
  ///  <code>promisedDate</code> and <code>note</code> may be sent. <code>version</code> is required.
  ///
  /// [body] - JSON object; see the operation description for its fields.
  @PATCH('/v1/orders/{id}')
  Future<OrderView> orderUpdate({
    @Path('id') required String id,
    @Body() required dynamic body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Cancels a draft whole, or the given (by default all remaining) quantities of a confirmed order,.
  ///  with a reason.
  ///
  /// Cancels a draft whole, or the given (by default all remaining) quantities of a confirmed order,.
  ///  with a reason. Dispatched history is kept; once nothing remains the order closes.
  @POST('/v1/orders/{id}/cancel')
  Future<OrderView> orderCancel({
    @Path('id') required String id,
    @Body() required OrderCancelRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Confirms a draft at its current <code>version</code>: prices every line, assigns the order number and.
  ///  stores revision 1.
  ///
  /// Confirms a draft at its current <code>version</code>: prices every line, assigns the order number and.
  ///  stores revision 1. The customer's credit limit, when set, must cover this order plus their other.
  ///  open orders and what they owe. Confirming a confirmed order returns it unchanged.
  @POST('/v1/orders/{id}/confirm')
  Future<OrderView> orderConfirm({
    @Path('id') required String id,
    @Body() required OrderConfirmRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Creates a draft dispatch from a confirmed order (<code>201</code>) for the given quantities, or.
  ///  every remaining quantity when the body is omitted.
  ///
  /// Creates a draft dispatch from a confirmed order (<code>201</code>) for the given quantities, or.
  ///  every remaining quantity when the body is omitted. Has no stock effect.
  @POST('/v1/orders/{id}/dispatch-drafts')
  Future<DispatchView> orderCreateDispatchDraft({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
    @Body() DispatchDraftRequest? body,
  });
}
