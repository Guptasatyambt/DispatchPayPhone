// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/create_dispatch_request.dart';
import '../models/cursor_page_dispatch_summary.dart';
import '../models/cursor_page_return_summary.dart';
import '../models/dispatch_cancel_request.dart';
import '../models/dispatch_confirm_request.dart';
import '../models/dispatch_settings.dart';
import '../models/dispatch_view.dart';
import '../models/inspect_request.dart';
import '../models/record_return_request.dart';
import '../models/return_view.dart';
import '../models/reverse_request.dart';

part 'm07_dispatch_returns_client.g.dart';

@RestApi()
abstract class M07DispatchReturnsClient {
  factory M07DispatchReturnsClient(Dio dio, {String? baseUrl}) = _M07DispatchReturnsClient;

  /// Returns the business's dispatch settings, such as the reversal window.
  ///
  /// Returns the business's dispatch settings, such as the reversal window.
  @GET('/v1/dispatch-settings')
  Future<DispatchSettings> dispatchSettings();

  /// Owner only.
  ///
  /// Owner only. <code>reversalWindowDays</code>: 0 to 3650, or <code>null</code> for no limit;.
  ///  <code>nearExpiryDays</code>: 0 to 3650. At least one is required; an omitted one is kept.
  ///
  /// [body] - JSON object; see the operation description for its fields.
  @PUT('/v1/dispatch-settings')
  Future<DispatchSettings> dispatchUpdateSettings({
    @Body() required dynamic body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists dispatches, newest first, with cursor pagination.
  ///
  /// Lists dispatches, newest first, with cursor pagination.
  ///
  /// [status] - one or more {@link DispatchStatus DispatchStatus}, comma-separated or repeated.
  ///
  /// [dateFrom] - first dispatch date included.
  ///
  /// [dateTo] - last dispatch date included.
  ///
  /// [q] - dispatch number prefix, ignoring case.
  ///
  /// [cursor] - <code>nextCursor</code> of the previous page.
  @GET('/v1/dispatches')
  Future<CursorPageDispatchSummary> dispatchList({
    @Query('size') int? size = 20,
    @Query('status') List<String>? status,
    @Query('customerId') String? customerId,
    @Query('godownId') String? godownId,
    @Query('orderId') String? orderId,
    @Query('dateFrom') String? dateFrom,
    @Query('dateTo') String? dateTo,
    @Query('q') String? q,
    @Query('cursor') String? cursor,
  });

  /// Creates a draft dispatch (<code>201</code>), direct or for an open order; no stock moves.
  ///
  /// Creates a draft dispatch (<code>201</code>), direct or for an open order; no stock moves.
  ///  Order-linked quantities must be within what the order has remaining.
  @POST('/v1/dispatches')
  Future<DispatchView> dispatchCreate({
    @Body() required CreateDispatchRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a dispatch with its lines, reversals and returns.
  ///
  /// Returns a dispatch with its lines, reversals and returns.
  @GET('/v1/dispatches/{id}')
  Future<DispatchView> dispatchGet({@Path('id') required String id});

  /// Drafts only.
  ///
  /// Drafts only. Omitted fields are left unchanged; <code>null</code> clears an optional detail.
  ///  <code>lines</code> replace all lines. <code>version</code> is required.
  ///
  /// [body] - JSON object; see the operation description for its fields.
  @PATCH('/v1/dispatches/{id}')
  Future<DispatchView> dispatchUpdate({
    @Path('id') required String id,
    @Body() required dynamic body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Cancels a draft with a reason (and a note for <code>OTHER</code>); a confirmed dispatch is reversed instead.
  ///
  /// Cancels a draft with a reason (and a note for <code>OTHER</code>); a confirmed dispatch is reversed instead.
  @POST('/v1/dispatches/{id}/cancel')
  Future<DispatchView> dispatchCancel({
    @Path('id') required String id,
    @Body() required DispatchCancelRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Confirms a draft at its current <code>version</code>: posts one DISPATCH stock movement per line,.
  ///  adds the quantities to the order and assigns the dispatch number.
  ///
  /// Confirms a draft at its current <code>version</code>: posts one DISPATCH stock movement per line,.
  ///  adds the quantities to the order and assigns the dispatch number. Nothing is posted when stock or.
  ///  the order's remaining quantity falls short. Confirming a confirmed dispatch returns it unchanged.
  @POST('/v1/dispatches/{id}/confirm')
  Future<DispatchView> dispatchConfirm({
    @Path('id') required String id,
    @Body() required DispatchConfirmRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Reverses the given quantities of a confirmed dispatch, or everything not yet reversed or returned,.
  ///  within the business's reversal window.
  ///
  /// Reverses the given quantities of a confirmed dispatch, or everything not yet reversed or returned,.
  ///  within the business's reversal window. Stock comes back into the godown, the order reopens and.
  ///  linked invoices are flagged for review.
  @POST('/v1/dispatches/{id}/reverse')
  Future<DispatchView> dispatchReverse({
    @Path('id') required String id,
    @Body() required ReverseRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists returns, newest first, with cursor pagination.
  ///
  /// Lists returns, newest first, with cursor pagination.
  ///
  /// [status] - one or more {@link ReturnStatus ReturnStatus}, comma-separated or repeated.
  @GET('/v1/returns')
  Future<CursorPageReturnSummary> returnList({
    @Query('size') int? size = 20,
    @Query('status') List<String>? status,
    @Query('dispatchId') String? dispatchId,
    @Query('customerId') String? customerId,
    @Query('godownId') String? godownId,
    @Query('cursor') String? cursor,
  });

  /// Records goods received back against a confirmed dispatch (<code>201</code>).
  ///
  /// Records goods received back against a confirmed dispatch (<code>201</code>). Each quantity must be.
  ///  within what its line has not had reversed or returned; no stock moves until inspection.
  @POST('/v1/returns')
  Future<ReturnView> returnRecord({
    @Body() required RecordReturnRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a return with its lines and inspection results.
  ///
  /// Returns a return with its lines and inspection results.
  @GET('/v1/returns/{id}')
  Future<ReturnView> returnGet({@Path('id') required String id});

  /// Inspects a received return at its current <code>version</code>: per line, how much is restocked and.
  ///  why the rest is written off.
  ///
  /// Inspects a received return at its current <code>version</code>: per line, how much is restocked and.
  ///  why the rest is written off. Restocked quantities post RETURN movements into the dispatch's godown.
  @POST('/v1/returns/{id}/inspect')
  Future<ReturnView> returnInspect({
    @Path('id') required String id,
    @Body() required InspectRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });
}
