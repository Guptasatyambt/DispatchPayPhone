// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/cursor_page_movement_view.dart';
import '../models/inward_request.dart';
import '../models/page_response_balance_view.dart';
import '../models/page_response_batch_balance_view.dart';
import '../models/stock_adjustment_request.dart';
import '../models/stock_document_view.dart';

part 'm05_stock_ledger_client.g.dart';

@RestApi()
abstract class M05StockLedgerClient {
  factory M05StockLedgerClient(Dio dio, {String? baseUrl}) = _M05StockLedgerClient;

  /// Posts a stock adjustment with a <code>reason</code>; <code>note</code> is required when the reason is <code>OTHER</code>.
  ///
  /// Posts a stock adjustment with a <code>reason</code>; <code>note</code> is required when the reason is <code>OTHER</code>.
  ///  Requires <code>STOCK_ADJUST</code>. Returns <code>201</code>.
  @POST('/v1/stock/adjustments')
  Future<StockDocumentView> stockAdjust({
    @Body() required StockAdjustmentRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists stock balances per godown and product; requires <code>STOCK_READ</code>.
  ///
  /// Lists stock balances per godown and product; requires <code>STOCK_READ</code>. <code>nonZero</code> hides empty balances.
  ///
  /// [page] - Zero-based page number.
  ///
  /// [size] - Page size, at most 100.
  @GET('/v1/stock/balances')
  Future<PageResponseBalanceView> stockBalances({
    @Query('nonZero') bool? nonZero = false,
    @Query('page') int? page = 0,
    @Query('size') int? size = 20,
    @Query('godownId') String? godownId,
    @Query('productId') String? productId,
  });

  /// Lists stock per batch of batch-tracked products, soonest expiry first within a product; requires.
  ///  <code>STOCK_READ</code>.
  ///
  /// Lists stock per batch of batch-tracked products, soonest expiry first within a product; requires.
  ///  <code>STOCK_READ</code>. <code>nonZero</code> hides empty batches.
  ///
  /// [page] - Zero-based page number.
  ///
  /// [size] - Page size, at most 100.
  @GET('/v1/stock/batch-balances')
  Future<PageResponseBatchBalanceView> stockBatchBalances({
    @Query('nonZero') bool? nonZero = false,
    @Query('page') int? page = 0,
    @Query('size') int? size = 20,
    @Query('godownId') String? godownId,
    @Query('productId') String? productId,
  });

  /// Posts an inward stock document (source <code>INWARD</code> by default, or <code>OPENING</code>); requires.
  ///  <code>STOCK_INWARD</code>.
  ///
  /// Posts an inward stock document (source <code>INWARD</code> by default, or <code>OPENING</code>); requires.
  ///  <code>STOCK_INWARD</code>. Returns <code>201</code>.
  @POST('/v1/stock/inwards')
  Future<StockDocumentView> stockInward({
    @Body() required InwardRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists stock movements, newest first, a cursor page at a time.
  ///
  /// Lists stock movements, newest first, a cursor page at a time.
  ///
  /// [from] - first posting instant included (ISO-8601).
  ///
  /// [to] - posting instant excluded (ISO-8601).
  ///
  /// [cursor] - <code>nextCursor</code> of the previous page.
  @GET('/v1/stock/movements')
  Future<CursorPageMovementView> stockMovements({
    @Query('size') int? size = 20,
    @Query('godownId') String? godownId,
    @Query('productId') String? productId,
    @Query('batchId') String? batchId,
    @Query('type') String? type,
    @Query('from') String? from,
    @Query('to') String? to,
    @Query('cursor') String? cursor,
  });
}
