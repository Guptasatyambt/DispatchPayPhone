// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/bank_account_request.dart';
import '../models/bank_account_view.dart';
import '../models/bank_credit_assign_request.dart';
import '../models/bank_credit_confirm_request.dart';
import '../models/bank_credit_duplicate_request.dart';
import '../models/bank_credit_unassign_request.dart';
import '../models/bank_credit_view.dart';
import '../models/cash_receipt_request.dart';
import '../models/cash_receipt_reverse_request.dart';
import '../models/cash_receipt_view.dart';
import '../models/cheque_clear_request.dart';
import '../models/cheque_receipt_request.dart';
import '../models/cheque_receipt_view.dart';
import '../models/cheque_return_request.dart';
import '../models/create_proof_request.dart';
import '../models/create_statement_import_request.dart';
import '../models/created_import.dart';
import '../models/cursor_page_bank_credit_view.dart';
import '../models/cursor_page_cash_receipt_view.dart';
import '../models/cursor_page_cheque_receipt_view.dart';
import '../models/cursor_page_payment_claim_view.dart';
import '../models/cursor_page_payment_item_view.dart';
import '../models/payment_claim_request.dart';
import '../models/payment_claim_view.dart';
import '../models/payment_detail_view.dart';
import '../models/proof_download.dart';
import '../models/proof_view.dart';
import '../models/statement_import_view.dart';
import '../models/withdraw_request.dart';

part 'm09_payment_evidence_receipts_client.g.dart';

@RestApi()
abstract class M09PaymentEvidenceReceiptsClient {
  factory M09PaymentEvidenceReceiptsClient(Dio dio, {String? baseUrl}) = _M09PaymentEvidenceReceiptsClient;

  /// Bank accounts by name; archived ones only when asked.
  ///
  /// Bank accounts by name; archived ones only when asked.
  @GET('/v1/bank-accounts')
  Future<List<BankAccountView>> bankAccountList({@Query('includeArchived') bool? includeArchived = false});

  /// Adds a bank account (<code>201</code>); owner only.
  ///
  /// Adds a bank account (<code>201</code>); owner only. <code>409 DUPLICATE_BANK_ACCOUNT</code> when the name is taken.
  @POST('/v1/bank-accounts')
  Future<BankAccountView> bankAccountCreate({
    @Body() required BankAccountRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// One bank account, archived or not.
  ///
  /// One bank account, archived or not.
  @GET('/v1/bank-accounts/{id}')
  Future<BankAccountView> bankAccountGet({@Path('id') required String id});

  /// Stops new statement imports into the account; owner only.
  ///
  /// Stops new statement imports into the account; owner only. Archiving again changes nothing.
  @POST('/v1/bank-accounts/{id}/archive')
  Future<BankAccountView> bankAccountArchive({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists credits, newest first, with cursor pagination.
  ///
  /// Lists credits, newest first, with cursor pagination. Requires <code>PAYMENT_READ</code>.
  @GET('/v1/bank-credits')
  Future<CursorPageBankCreditView> bankCreditList({
    @Query('size') int? size = 20,
    @Query('bankAccountId') String? bankAccountId,
    @Query('status') String? status,
    @Query('customerId') String? customerId,
    @Query('importId') String? importId,
    @Query('cursor') String? cursor,
  });

  /// Returns a credit with every payment it settled.
  ///
  /// Returns a credit with every payment it settled. Requires <code>PAYMENT_READ</code>.
  @GET('/v1/bank-credits/{id}')
  Future<BankCreditView> bankCreditGet({@Path('id') required String id});

  /// Assigns an unassigned credit to a customer, lowering their balance, optionally allocating parts of.
  ///  it to their open invoices.
  ///
  /// Assigns an unassigned credit to a customer, lowering their balance, optionally allocating parts of.
  ///  it to their open invoices. Requires <code>ALLOCATION_MANAGE</code>; <code>409 INVALID_CREDIT_STATE</code>.
  ///  unless unassigned; <code>409 OVER_ALLOCATION</code> beyond an invoice's outstanding.
  @POST('/v1/bank-credits/{id}/assign')
  Future<BankCreditView> bankCreditAssign({
    @Path('id') required String id,
    @Body() required BankCreditAssignRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Confirms a credit that needs review as a credit of its own.
  ///
  /// Confirms a credit that needs review as a credit of its own. Requires <code>STATEMENT_IMPORT</code>;.
  ///  <code>409 INVALID_CREDIT_STATE</code> unless it needs review.
  @POST('/v1/bank-credits/{id}/confirm')
  Future<BankCreditView> bankCreditConfirm({
    @Path('id') required String id,
    @Body() required BankCreditConfirmRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Marks a credit that needs review as a repeat of another.
  ///
  /// Marks a credit that needs review as a repeat of another. Requires <code>STATEMENT_IMPORT</code>;.
  ///  <code>409 INVALID_CREDIT_STATE</code> unless it needs review.
  @POST('/v1/bank-credits/{id}/mark-duplicate')
  Future<BankCreditView> bankCreditMarkDuplicate({
    @Path('id') required String id,
    @Body() required BankCreditDuplicateRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Takes an assigned credit back with a reason, reversing its payment and allocations.
  ///
  /// Takes an assigned credit back with a reason, reversing its payment and allocations. Requires.
  ///  <code>ALLOCATION_MANAGE</code>; <code>409 INVALID_CREDIT_STATE</code> unless assigned.
  @POST('/v1/bank-credits/{id}/unassign')
  Future<BankCreditView> bankCreditUnassign({
    @Path('id') required String id,
    @Body() required BankCreditUnassignRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists cash receipts, newest first, with cursor pagination.
  ///
  /// Lists cash receipts, newest first, with cursor pagination. With <code>PAYMENT_READ</code> every.
  ///  receipt; with only <code>CASH_RECEIPT_RECORD</code> those the caller received.
  @GET('/v1/cash-receipts')
  Future<CursorPageCashReceiptView> cashReceiptList({
    @Query('size') int? size = 20,
    @Query('customerId') String? customerId,
    @Query('status') String? status,
    @Query('invoiceId') String? invoiceId,
    @Query('cursor') String? cursor,
  });

  /// Records cash the caller received (<code>201</code>).
  ///
  /// Records cash the caller received (<code>201</code>). Requires <code>CASH_RECEIPT_RECORD</code>;.
  ///  <code>409 OVER_ALLOCATION</code> when an allocation exceeds what an invoice has outstanding.
  @POST('/v1/cash-receipts')
  Future<CashReceiptView> cashReceiptRecord({
    @Body() required CashReceiptRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a cash receipt with its allocations and reversal.
  ///
  /// Returns a cash receipt with its allocations and reversal.
  @GET('/v1/cash-receipts/{id}')
  Future<CashReceiptView> cashReceiptGet({@Path('id') required String id});

  /// Reverses a receipt with a reason, reopening the invoices it settled.
  ///
  /// Reverses a receipt with a reason, reopening the invoices it settled. Requires.
  ///  <code>CASH_RECEIPT_REVERSE</code>; <code>409 INVALID_PAYMENT_STATE</code> when already reversed.
  @POST('/v1/cash-receipts/{id}/reverse')
  Future<CashReceiptView> cashReceiptReverse({
    @Path('id') required String id,
    @Body() required CashReceiptReverseRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists cheques, newest first, with cursor pagination.
  ///
  /// Lists cheques, newest first, with cursor pagination. Requires <code>PAYMENT_READ</code> or.
  ///  <code>CHEQUE_MANAGE</code>.
  ///
  /// [chequeDateTo] - only cheques dated on or before this date, like 2026-12-01.
  @GET('/v1/cheque-receipts')
  Future<CursorPageChequeReceiptView> chequeReceiptList({
    @Query('size') int? size = 20,
    @Query('customerId') String? customerId,
    @Query('status') String? status,
    @Query('chequeDateTo') String? chequeDateTo,
    @Query('invoiceId') String? invoiceId,
    @Query('cursor') String? cursor,
  });

  /// Records a received cheque as <code>PENDING</code> (<code>201</code>).
  ///
  /// Records a received cheque as <code>PENDING</code> (<code>201</code>). <code>409 DUPLICATE_CHEQUE</code> when.
  ///  the customer's cheque with that bank and number is already recorded.
  @POST('/v1/cheque-receipts')
  Future<ChequeReceiptView> chequeReceiptRecord({
    @Body() required ChequeReceiptRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a cheque with its clearances (and their allocations) and returns.
  ///
  /// Returns a cheque with its clearances (and their allocations) and returns.
  @GET('/v1/cheque-receipts/{id}')
  Future<ChequeReceiptView> chequeReceiptGet({@Path('id') required String id});

  /// Clears a pending cheque with the bank's reference, settling it.
  ///
  /// Clears a pending cheque with the bank's reference, settling it. <code>409 INVALID_CHEQUE_STATE</code>.
  ///  when not pending or before its cheque date; <code>409 DUPLICATE_BANK_REFERENCE</code> when the.
  ///  reference already settled a payment; <code>409 OVER_ALLOCATION</code> when an allocation exceeds what.
  ///  an invoice has outstanding.
  @POST('/v1/cheque-receipts/{id}/clear')
  Future<ChequeReceiptView> chequeReceiptClear({
    @Path('id') required String id,
    @Body() required ChequeClearRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Presents a returned cheque again; it is <code>PENDING</code> as its next presentation.
  ///
  /// Presents a returned cheque again; it is <code>PENDING</code> as its next presentation.
  ///  <code>409 INVALID_CHEQUE_STATE</code> unless returned.
  @POST('/v1/cheque-receipts/{id}/represent')
  Future<ChequeReceiptView> chequeReceiptRepresent({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Records that a pending or cleared cheque came back unpaid; a cleared one's payment and.
  ///  allocations are reversed.
  ///
  /// Records that a pending or cleared cheque came back unpaid; a cleared one's payment and.
  ///  allocations are reversed. <code>409 INVALID_CHEQUE_STATE</code> when already returned.
  @POST('/v1/cheque-receipts/{id}/return')
  Future<ChequeReceiptView> chequeReceiptReturnCheque({
    @Path('id') required String id,
    @Body() required ChequeReturnRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists claims, newest first, with cursor pagination.
  ///
  /// Lists claims, newest first, with cursor pagination. With <code>PAYMENT_READ</code> every claim;.
  ///  with only <code>PAYMENT_CLAIM_SUBMIT</code> the caller's own.
  @GET('/v1/payment-claims')
  Future<CursorPagePaymentClaimView> paymentClaimList({
    @Query('size') int? size = 20,
    @Query('customerId') String? customerId,
    @Query('status') String? status,
    @Query('method') String? method,
    @Query('invoiceId') String? invoiceId,
    @Query('cursor') String? cursor,
  });

  /// Submits a payment claim (<code>201</code>).
  ///
  /// Submits a payment claim (<code>201</code>). Requires <code>PAYMENT_CLAIM_SUBMIT</code>. A reference already.
  ///  claimed for the same method fails with <code>409 DUPLICATE_PAYMENT_REFERENCE</code>.
  @POST('/v1/payment-claims')
  Future<PaymentClaimView> paymentClaimSubmit({
    @Body() required PaymentClaimRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a claim: any with <code>PAYMENT_READ</code>, otherwise only the caller's own.
  ///
  /// Returns a claim: any with <code>PAYMENT_READ</code>, otherwise only the caller's own.
  @GET('/v1/payment-claims/{id}')
  Future<PaymentClaimView> paymentClaimGet({@Path('id') required String id});

  /// Withdraws a submitted claim; its reference may then be claimed again.
  ///
  /// Withdraws a submitted claim; its reference may then be claimed again. Only its submitter or the.
  ///  owner may (<code>409 INVALID_CLAIM_STATE</code> when already withdrawn).
  @POST('/v1/payment-claims/{id}/withdraw')
  Future<PaymentClaimView> paymentClaimWithdraw({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
    @Body() WithdrawRequest? body,
  });

  /// Attaches a proof to a submitted claim (<code>201</code>) and returns its <code>upload</code>: send the file.
  ///  with that method, URL and headers.
  ///
  /// Attaches a proof to a submitted claim (<code>201</code>) and returns its <code>upload</code>: send the file.
  ///  with that method, URL and headers. Only the claim's submitter or the owner may;.
  ///  <code>409 PROOF_LIMIT_REACHED</code> when the claim has all its proofs.
  @POST('/v1/payment-proofs')
  Future<ProofView> paymentProofCreate({
    @Body() required CreateProofRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a proof, for whoever may read its claim.
  ///
  /// Returns a proof, for whoever may read its claim.
  @GET('/v1/payment-proofs/{id}')
  Future<ProofView> paymentProofGet({@Path('id') required String id});

  /// Checks the uploaded file and makes the proof <code>AVAILABLE</code>, or <code>REJECTED</code> with a.
  ///  reason (the file is then deleted).
  ///
  /// Checks the uploaded file and makes the proof <code>AVAILABLE</code>, or <code>REJECTED</code> with a.
  ///  reason (the file is then deleted). <code>409 FILE_NOT_UPLOADED</code> before the upload.
  @POST('/v1/payment-proofs/{id}/complete')
  Future<ProofView> paymentProofComplete({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// A short-lived link to download an available proof.
  ///
  /// A short-lived link to download an available proof.
  @GET('/v1/payment-proofs/{id}/download')
  Future<ProofDownload> paymentProofDownload({@Path('id') required String id});

  /// Lists money records, newest first, with cursor pagination.
  ///
  /// Lists money records, newest first, with cursor pagination. With <code>PAYMENT_READ</code> every.
  ///  record; otherwise the cash receipts (<code>CASH_RECEIPT_RECORD</code>) and cheques.
  ///  (<code>CHEQUE_MANAGE</code>) the caller recorded.
  ///
  /// [source] - <code>CASH_RECEIPT</code>, <code>CHEQUE</code> or <code>BANK_CREDIT</code>.
  ///
  /// [settlement] - <code>UNSETTLED</code>, <code>SETTLED</code> or <code>REVERSED</code>.
  ///
  /// [allocatable] - <code>true</code>: only verified, settled records with something unapplied.
  @GET('/v1/payments')
  Future<CursorPagePaymentItemView> paymentList({
    @Query('size') int? size = 20,
    @Query('source') String? source,
    @Query('customerId') String? customerId,
    @Query('settlement') String? settlement,
    @Query('allocatable') bool? allocatable,
    @Query('cursor') String? cursor,
  });

  /// One record, by the id of its cash receipt, cheque or bank credit, with every payment it settled.
  ///
  /// One record, by the id of its cash receipt, cheque or bank credit, with every payment it settled.
  @GET('/v1/payments/{id}')
  Future<PaymentDetailView> paymentGet({@Path('id') required String id});

  /// Starts a statement import into an active bank account and returns a short-lived upload URL.
  ///  (<code>201</code>).
  ///
  /// Starts a statement import into an active bank account and returns a short-lived upload URL.
  ///  (<code>201</code>).
  @POST('/v1/statement-imports')
  Future<CreatedImport> statementImportCreate({
    @Body() required CreateStatementImportRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// The import with, once committed, its credits, debits, credits needing review and skipped rows.
  ///
  /// The import with, once committed, its credits, debits, credits needing review and skipped rows.
  @GET('/v1/statement-imports/{id}')
  Future<StatementImportView> statementImportGet({@Path('id') required String id});
}
