// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/create_invoice_import_request.dart';
import '../models/create_invoice_request.dart';
import '../models/created_import.dart';
import '../models/credit_adjustment_request.dart';
import '../models/credit_note_reprice_request.dart';
import '../models/credit_note_request.dart';
import '../models/credit_view.dart';
import '../models/cursor_page_credit_view.dart';
import '../models/cursor_page_invoice_summary.dart';
import '../models/decision_request.dart';
import '../models/invoice_opening_balance_request.dart';
import '../models/invoice_suggestion.dart';
import '../models/invoice_view.dart';
import '../models/link_request.dart';
import '../models/price_invoice_request.dart';
import '../models/resolve_review_request.dart';
import '../models/statement.dart';

part 'm08_invoices_receivables_client.g.dart';

@RestApi()
abstract class M08InvoicesReceivablesClient {
  factory M08InvoicesReceivablesClient(Dio dio, {String? baseUrl}) = _M08InvoicesReceivablesClient;

  /// Lists credit notes, newest first, with cursor pagination.
  ///
  /// Lists credit notes, newest first, with cursor pagination.
  @GET('/v1/credit-notes')
  Future<CursorPageCreditView> creditListCreditNotes({
    @Query('size') int? size = 20,
    @Query('customerId') String? customerId,
    @Query('invoiceId') String? invoiceId,
    @Query('status') String? status,
    @Query('cursor') String? cursor,
  });

  /// Creates a credit note pending approval (<code>201</code>); it counts only once approved.
  ///
  /// Creates a credit note pending approval (<code>201</code>); it counts only once approved. Requires.
  ///  <code>RECEIVABLE_ADJUST</code>; against an invoice, it must fit what is outstanding.
  @POST('/v1/credit-notes')
  Future<CreditView> creditCreateCreditNote({
    @Body() required CreditNoteRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a credit note.
  ///
  /// Returns a credit note.
  @GET('/v1/credit-notes/{id}')
  Future<CreditView> creditGetCreditNote({@Path('id') required String id});

  /// Changes line prices of a pending credit note built from a return (by default each returned item.
  ///  is priced at its invoice line's price); the amount follows.
  ///
  /// Changes line prices of a pending credit note built from a return (by default each returned item.
  ///  is priced at its invoice line's price); the amount follows. Requires <code>RECEIVABLE_ADJUST</code>.
  @PATCH('/v1/credit-notes/{id}')
  Future<CreditView> creditRepriceCreditNote({
    @Path('id') required String id,
    @Body() required CreditNoteRepriceRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Approves a pending credit note.
  ///
  /// Approves a pending credit note. The approver needs <code>RECEIVABLE_ADJUST</code> and must differ from.
  ///  its creator unless they are the owner; against an invoice it must still fit what is outstanding.
  ///  (<code>409 OVER_ADJUSTMENT</code> otherwise).
  @POST('/v1/credit-notes/{id}/approve')
  Future<CreditView> creditApproveCreditNote({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
    @Body() DecisionRequest? body,
  });

  /// Rejects a pending credit note; it then never counts.
  ///
  /// Rejects a pending credit note; it then never counts.
  @POST('/v1/credit-notes/{id}/reject')
  Future<CreditView> creditRejectCreditNote({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
    @Body() DecisionRequest? body,
  });

  /// For customers added before receivables; new customers give it when they are created.
  ///
  /// For customers added before receivables; new customers give it when they are created.
  @POST('/v1/customers/{id}/opening-balance')
  Future<InvoiceView> invoiceOpeningBalance({
    @Path('id') required String id,
    @Body() required InvoiceOpeningBalanceRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns the customer's statement: opening balance, invoices, credits and running balance.
  ///
  /// Returns the customer's statement: opening balance, invoices, credits and running balance.
  ///
  /// [from] - first date included; the whole history when omitted.
  ///
  /// [to] - last date included; today when omitted.
  @GET('/v1/customers/{id}/statement')
  Future<Statement> invoiceStatement({
    @Path('id') required String id,
    @Query('from') String? from,
    @Query('to') String? to,
  });

  /// Links a confirmed dispatch to an invoice of the same customer: an existing one (by id or number).
  ///  or a new external invoice.
  ///
  /// Links a confirmed dispatch to an invoice of the same customer: an existing one (by id or number).
  ///  or a new external invoice. Linking the same pair again changes nothing.
  @POST('/v1/dispatches/{id}/invoice-link')
  Future<InvoiceView> invoiceLink({
    @Path('id') required String id,
    @Body() required LinkRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// What the dispatch is worth at its order's prices, and the invoices already linked to it.
  ///
  /// What the dispatch is worth at its order's prices, and the invoices already linked to it.
  @GET('/v1/dispatches/{id}/invoice-suggestion')
  Future<InvoiceSuggestion> invoiceSuggest({@Path('id') required String id});

  /// Starts an invoice import and returns a short-lived upload URL; requires <code>IMPORT_MANAGE</code>.
  ///
  /// Starts an invoice import and returns a short-lived upload URL; requires <code>IMPORT_MANAGE</code>. Returns <code>201</code>.
  @POST('/v1/invoice-imports')
  Future<CreatedImport> invoiceImportCreate({
    @Body() required CreateInvoiceImportRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists invoices, newest first, with cursor pagination.
  ///
  /// Lists invoices, newest first, with cursor pagination.
  ///
  /// [status] - <code>PRICE_PENDING</code> (lines to price), <code>OPEN</code> (something outstanding) or <code>SETTLED</code>.
  ///
  /// [overdue] - only open invoices past their due date.
  ///
  /// [needsReview] - only invoices flagged by a dispatch reversal (<code>true</code>) or not (<code>false</code>).
  ///
  /// [q] - invoice-number prefix, ignoring case.
  @GET('/v1/invoices')
  Future<CursorPageInvoiceSummary> invoiceList({
    @Query('overdue') bool? overdue = false,
    @Query('size') int? size = 20,
    @Query('customerId') String? customerId,
    @Query('kind') String? kind,
    @Query('status') String? status,
    @Query('needsReview') bool? needsReview,
    @Query('q') String? q,
    @Query('dateFrom') String? dateFrom,
    @Query('dateTo') String? dateTo,
    @Query('dispatchId') String? dispatchId,
    @Query('cursor') String? cursor,
  });

  /// Issues an invoice by hand, with product lines.
  ///
  /// Issues an invoice by hand, with product lines. Lines without a price (none given, none on the.
  ///  product) leave it <code>PRICE_PENDING</code>, not owed until priced.
  @POST('/v1/invoices')
  Future<InvoiceView> invoiceCreate({
    @Body() required CreateInvoiceRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns an invoice with its amounts, lines, linked dispatches, credits and outstanding balance.
  ///
  /// Returns an invoice with its amounts, lines, linked dispatches, credits and outstanding balance.
  @GET('/v1/invoices/{id}')
  Future<InvoiceView> invoiceGet({@Path('id') required String id});

  /// Prices a <code>PRICE_PENDING</code> invoice last read at <code>version</code>: line prices, discounts, tax.
  ///  rates, charges, due date and note.
  ///
  /// Prices a <code>PRICE_PENDING</code> invoice last read at <code>version</code>: line prices, discounts, tax.
  ///  rates, charges, due date and note. It turns <code>OPEN</code> (owed) once every line is priced; a.
  ///  priced invoice changes only through credit notes and adjustments (<code>409</code>).
  @PATCH('/v1/invoices/{id}')
  Future<InvoiceView> invoicePrice({
    @Path('id') required String id,
    @Body() required PriceInvoiceRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Clears the review flag a reversed dispatch raised, with a note on what was done about it.
  ///
  /// Clears the review flag a reversed dispatch raised, with a note on what was done about it.
  @POST('/v1/invoices/{id}/resolve-review')
  Future<InvoiceView> invoiceResolveReview({
    @Path('id') required String id,
    @Body() required ResolveReviewRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists receivable adjustments, newest first, with cursor pagination.
  ///
  /// Lists receivable adjustments, newest first, with cursor pagination.
  @GET('/v1/receivable-adjustments')
  Future<CursorPageCreditView> creditListAdjustments({
    @Query('size') int? size = 20,
    @Query('customerId') String? customerId,
    @Query('invoiceId') String? invoiceId,
    @Query('status') String? status,
    @Query('cursor') String? cursor,
  });

  /// Creates a receivable adjustment against an invoice, pending approval (<code>201</code>); it counts.
  ///  only once approved.
  ///
  /// Creates a receivable adjustment against an invoice, pending approval (<code>201</code>); it counts.
  ///  only once approved. Requires <code>RECEIVABLE_ADJUST</code>.
  @POST('/v1/receivable-adjustments')
  Future<CreditView> creditCreateAdjustment({
    @Body() required CreditAdjustmentRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a receivable adjustment.
  ///
  /// Returns a receivable adjustment.
  @GET('/v1/receivable-adjustments/{id}')
  Future<CreditView> creditGetAdjustment({@Path('id') required String id});

  /// Approves a pending adjustment.
  ///
  /// Approves a pending adjustment. The approver needs <code>RECEIVABLE_ADJUST</code> and must differ from.
  ///  its creator unless they are the owner; it must still fit what the invoice has outstanding.
  ///  (<code>409 OVER_ADJUSTMENT</code> otherwise).
  @POST('/v1/receivable-adjustments/{id}/approve')
  Future<CreditView> creditApproveAdjustment({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
    @Body() DecisionRequest? body,
  });

  /// Rejects a pending adjustment; it then never counts.
  ///
  /// Rejects a pending adjustment; it then never counts.
  @POST('/v1/receivable-adjustments/{id}/reject')
  Future<CreditView> creditRejectAdjustment({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
    @Body() DecisionRequest? body,
  });
}
