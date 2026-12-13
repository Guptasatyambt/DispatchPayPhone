// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/allocate_request.dart';
import '../models/allocation_detail_view.dart';
import '../models/allocation_outcome_view.dart';
import '../models/allocation_reverse_request.dart';
import '../models/candidates_view.dart';
import '../models/cursor_page_allocation_detail_view.dart';
import '../models/cursor_page_customer_advance_view.dart';
import '../models/decision_view.dart';
import '../models/matching_decision_request.dart';

part 'm10_matching_allocation_client.g.dart';

@RestApi()
abstract class M10MatchingAllocationClient {
  factory M10MatchingAllocationClient(Dio dio, {String? baseUrl}) = _M10MatchingAllocationClient;

  /// Lists allocations, newest first, with cursor pagination.
  ///
  /// Lists allocations, newest first, with cursor pagination. Requires <code>PAYMENT_READ</code>.
  ///
  /// [fromId] - a money record (<code>/v1/payments/{id</code>}) or credit note.
  ///
  /// [status] - <code>ACTIVE</code> or <code>REVERSED</code>.
  @GET('/v1/allocations')
  Future<CursorPageAllocationDetailView> allocationList({
    @Query('size') int? size = 20,
    @Query('fromId') String? fromId,
    @Query('invoiceId') String? invoiceId,
    @Query('customerId') String? customerId,
    @Query('status') String? status,
    @Query('cursor') String? cursor,
  });

  /// Returns one allocation.
  ///
  /// Returns one allocation. Requires <code>PAYMENT_READ</code>.
  @GET('/v1/allocations/{id}')
  Future<AllocationDetailView> allocationGet({@Path('id') required String id});

  /// Reverses an active allocation with a reason, reopening its invoice.
  ///
  /// Reverses an active allocation with a reason, reopening its invoice. Requires.
  ///  <code>ALLOCATION_MANAGE</code>; <code>409 INVALID_ALLOCATION_STATE</code> when already reversed.
  @POST('/v1/allocations/{id}/reverse')
  Future<AllocationDetailView> allocationReverse({
    @Path('id') required String id,
    @Body() required AllocationReverseRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists customer advances, newest first: settled payments and approved credit notes on account.
  ///  with something unapplied.
  ///
  /// Lists customer advances, newest first: settled payments and approved credit notes on account.
  ///  with something unapplied. Requires <code>PAYMENT_READ</code>.
  ///
  /// [type] - <code>PAYMENT</code> or <code>CREDIT_NOTE</code>.
  @GET('/v1/customer-advances')
  Future<CursorPageCustomerAdvanceView> allocationAdvances({
    @Query('size') int? size = 20,
    @Query('customerId') String? customerId,
    @Query('type') String? type,
    @Query('cursor') String? cursor,
  });

  /// Allocates an advance's unapplied value to the customer's open invoices (<code>201</code>).
  ///
  /// Allocates an advance's unapplied value to the customer's open invoices (<code>201</code>). <code>id</code>.
  ///  is a money record (<code>/v1/payments/{id</code>}) or an approved credit note on account. Requires.
  ///  <code>ALLOCATION_MANAGE</code>; <code>409 OVER_ALLOCATION</code> beyond what is unapplied or outstanding.
  @POST('/v1/customer-advances/{id}/allocations')
  Future<AllocationOutcomeView> allocationAllocateAdvance({
    @Path('id') required String id,
    @Body() required AllocateRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Allocates parts of a money record's settled payment to the customer's open invoices.
  ///  (<code>201</code>); partial and split allocations allowed.
  ///
  /// Allocates parts of a money record's settled payment to the customer's open invoices.
  ///  (<code>201</code>); partial and split allocations allowed. <code>id</code> is the cash receipt, cheque or.
  ///  bank credit, as in <code>/v1/payments/{id</code>}. Requires <code>ALLOCATION_MANAGE</code>;.
  ///  <code>409 INVALID_PAYMENT_STATE</code> unless verified and settled; <code>409 OVER_ALLOCATION</code> beyond.
  ///  the unapplied amount or an invoice's outstanding.
  @POST('/v1/payments/{id}/allocations')
  Future<AllocationOutcomeView> allocationAllocatePayment({
    @Path('id') required String id,
    @Body() required AllocateRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns the open invoices proposed for the money, strongest evidence first, each with its rules.
  ///  and reasons.
  ///
  /// Returns the open invoices proposed for the money, strongest evidence first, each with its rules.
  ///  and reasons. Requires <code>PAYMENT_READ</code> or <code>ALLOCATION_MANAGE</code>. Never applies anything.
  @GET('/v1/payments/{id}/candidates')
  Future<CandidatesView> matchingCandidates({@Path('id') required String id});

  /// Lists every decision on the money record, oldest first.
  ///
  /// Lists every decision on the money record, oldest first. Requires <code>PAYMENT_READ</code> or <code>ALLOCATION_MANAGE</code>.
  @GET('/v1/payments/{id}/matching-decisions')
  Future<List<DecisionView>> matchingDecisions({@Path('id') required String id});

  /// Approves (allocating in the same step) or rejects a current candidate (<code>201</code>).
  ///
  /// Approves (allocating in the same step) or rejects a current candidate (<code>201</code>). Requires.
  ///  <code>ALLOCATION_MANAGE</code>; <code>422</code> when the invoice is not a current candidate.
  @POST('/v1/payments/{id}/matching-decisions')
  Future<DecisionView> matchingDecide({
    @Path('id') required String id,
    @Body() required MatchingDecisionRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });
}
