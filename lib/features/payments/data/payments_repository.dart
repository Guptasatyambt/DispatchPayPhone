import 'dart:typed_data';

import 'package:dio/dio.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m09_payment_evidence_receipts_client.dart';
import '../../../core/api/generated/models/allocation_request.dart';
import '../../../core/api/generated/models/bank_account_request.dart';
import '../../../core/api/generated/models/bank_account_view.dart';
import '../../../core/api/generated/models/bank_credit_assign_request.dart';
import '../../../core/api/generated/models/bank_credit_confirm_request.dart';
import '../../../core/api/generated/models/bank_credit_duplicate_request.dart';
import '../../../core/api/generated/models/bank_credit_unassign_request.dart';
import '../../../core/api/generated/models/bank_credit_view.dart';
import '../../../core/api/generated/models/cash_receipt_request.dart';
import '../../../core/api/generated/models/cash_receipt_reverse_request.dart';
import '../../../core/api/generated/models/cash_receipt_view.dart';
import '../../../core/api/generated/models/cheque_clear_request.dart';
import '../../../core/api/generated/models/cheque_receipt_request.dart';
import '../../../core/api/generated/models/cheque_receipt_view.dart';
import '../../../core/api/generated/models/cheque_return_request.dart';
import '../../../core/api/generated/models/claimed_invoice_request.dart';
import '../../../core/api/generated/models/create_proof_request.dart';
import '../../../core/api/generated/models/create_statement_import_request.dart';
import '../../../core/api/generated/models/created_import.dart';
import '../../../core/api/generated/models/payment_claim_request.dart';
import '../../../core/api/generated/models/payment_claim_view.dart';
import '../../../core/api/generated/models/payment_detail_view.dart';
import '../../../core/api/generated/models/payment_item_view.dart';
import '../../../core/api/generated/models/proof_download.dart';
import '../../../core/api/generated/models/proof_view.dart';
import '../../../core/api/generated/models/statement_import_view.dart';
import '../../../core/api/generated/models/withdraw_request.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';
import '../../imports/data/import_repository.dart';

/// How a customer says they paid.
abstract final class PaymentMethod {
  static const upi = 'UPI';
  static const bankTransfer = 'BANK_TRANSFER';
  static const cheque = 'CHEQUE';
  static const cash = 'CASH';
  static const other = 'OTHER';

  static const all = [upi, bankTransfer, cheque, cash, other];

  /// Methods whose claim needs the bank's or cheque's reference.
  static const needsReference = {upi, bankTransfer, cheque};
}

/// A claim is only the customer's word; it becomes RECEIVED once money answers it.
abstract final class ClaimStatus {
  static const submitted = 'SUBMITTED';
  static const received = 'RECEIVED';
  static const withdrawn = 'WITHDRAWN';
}

abstract final class ProofStatus {
  static const awaitingUpload = 'AWAITING_UPLOAD';
  static const pendingScan = 'PENDING_SCAN';
  static const available = 'AVAILABLE';
  static const rejected = 'REJECTED';
  static const expired = 'EXPIRED';
}

/// A cash receipt settles at once; a reversed one counts for nothing.
abstract final class ReceiptStatus {
  static const settled = 'SETTLED';
  static const reversed = 'REVERSED';
}

/// A cheque counts only once CLEARED.
abstract final class ChequeStatus {
  static const pending = 'PENDING';
  static const cleared = 'CLEARED';
  static const returned = 'RETURNED';
}

/// Bank credits from imported statements.
abstract final class BankCreditStatus {
  static const needsReview = 'NEEDS_REVIEW';
  static const unassigned = 'UNASSIGNED';
  static const assigned = 'ASSIGNED';
  static const linked = 'LINKED';
  static const duplicate = 'DUPLICATE';

  static const all = [needsReview, unassigned, assigned, linked, duplicate];
}

/// Where a money record comes from.
abstract final class PaymentSource {
  static const cash = 'CASH_RECEIPT';
  static const cheque = 'CHEQUE';
  static const bankCredit = 'BANK_CREDIT';
}

/// The four separate facts about a money record.
abstract final class EvidenceStatus {
  static const none = 'NONE';
  static const claimed = 'CLAIMED';
  static const verified = 'VERIFIED';
}

abstract final class CaptureStatus {
  static const received = 'RECEIVED';
  static const pendingClearance = 'PENDING_CLEARANCE';
  static const cleared = 'CLEARED';
  static const returned = 'RETURNED';
}

abstract final class SettlementStatus {
  static const unsettled = 'UNSETTLED';
  static const settled = 'SETTLED';
  static const reversed = 'REVERSED';
}

abstract final class AllocationStatus {
  static const unallocated = 'UNALLOCATED';
  static const partial = 'PARTIAL';
  static const full = 'FULL';
}

/// File types a payment proof may be.
const proofContentTypes = {'jpg': 'image/jpeg', 'jpeg': 'image/jpeg', 'png': 'image/png', 'pdf': 'application/pdf'};

/// A file the user picked to send.
class PickedFile {
  const PickedFile(this.name, this.bytes, this.contentType);

  final String name;
  final Uint8List bytes;
  final String contentType;
}

/// Part of a payment applied to one open invoice, in paise.
typedef InvoiceShare = ({String invoiceId, int amount});

/// Payment evidence and receipts (backend module M09): claims with proof
/// files, cash receipts, cheques, bank accounts, statement imports and the
/// bank credits they bring, and the combined list of money records. A claim
/// never lowers what a customer owes; received money does. Commands carry an
/// `Idempotency-Key`.
class PaymentsRepository {
  PaymentsRepository(this._api, this._storage);

  final M09PaymentEvidenceReceiptsClient _api;

  /// Talks to object storage, not the API: no auth or business headers.
  final Dio _storage;

  static const pageSize = 30;

  // Claims

  Future<PageChunk<PaymentClaimView>> claims(String? next, {String? status, String? customerId}) async {
    final r = await _api.paymentClaimList(size: pageSize, cursor: next, status: status, customerId: customerId);
    return PageChunk.fromCursor(r.items ?? const [], nextCursor: r.nextCursor);
  }

  Future<PaymentClaimView> claim(String id) => _api.paymentClaimGet(id: id);

  Future<PaymentClaimView> submitClaim({
    required String customerId,
    required String method,
    required int amount,
    String? reference,
    LocalDate? paidOn,
    List<String> invoiceIds = const [],
    String? note,
    required CommandKey key,
  }) {
    final body = PaymentClaimRequest(
      customerId: customerId,
      method: method,
      amount: amount,
      reference: blankToNull(reference),
      paidOn: paidOn?.toWire(),
      invoices: [for (final id in invoiceIds) ClaimedInvoiceRequest(invoiceId: id)],
      note: blankToNull(note),
    );
    return _api.paymentClaimSubmit(body: body, idempotencyKey: key.keyFor(['claim', body.toJson()]));
  }

  Future<PaymentClaimView> withdrawClaim(PaymentClaimView claim, String? note, CommandKey key) {
    final body = WithdrawRequest(note: blankToNull(note));
    return _api.paymentClaimWithdraw(
      id: claim.id!,
      body: body,
      idempotencyKey: key.keyFor(['withdraw', claim.id, body.toJson()]),
    );
  }

  /// Attaches [file] to a claim: registers it, sends it to storage, then has
  /// the backend check it. Returns the proof as the check left it.
  Future<ProofView> attachProof(String claimId, PickedFile file, CommandKey key) async {
    final body = CreateProofRequest(
      claimId: claimId,
      fileName: file.name,
      contentType: file.contentType,
      sizeBytes: file.bytes.length,
    );
    final proof = await _api.paymentProofCreate(body: body, idempotencyKey: key.keyFor(['proof', body.toJson()]));
    final upload = proof.upload;
    if (upload?.url != null) {
      await _storage.request<void>(
        upload!.url!,
        data: Stream<List<int>>.value(file.bytes),
        options: Options(
          method: upload.method ?? 'PUT',
          headers: {...?upload.headers, Headers.contentLengthHeader: file.bytes.length},
          responseType: ResponseType.plain,
        ),
      );
    }
    return _api.paymentProofComplete(id: proof.id!, idempotencyKey: key.keyFor(['proof-complete', proof.id]));
  }

  Future<ProofDownload> proofDownload(String proofId) => _api.paymentProofDownload(id: proofId);

  // Cash

  Future<PageChunk<CashReceiptView>> cashReceipts(String? next, {String? status, String? customerId}) async {
    final r = await _api.cashReceiptList(size: pageSize, cursor: next, status: status, customerId: customerId);
    return PageChunk.fromCursor(r.items ?? const [], nextCursor: r.nextCursor);
  }

  Future<CashReceiptView> cashReceipt(String id) => _api.cashReceiptGet(id: id);

  Future<CashReceiptView> recordCash({
    required String customerId,
    required int amount,
    LocalDate? receivedOn,
    String? claimId,
    List<InvoiceShare> shares = const [],
    String? note,
    required CommandKey key,
  }) {
    final body = CashReceiptRequest(
      customerId: customerId,
      amount: amount,
      receivedOn: receivedOn?.toWire(),
      claimId: claimId,
      allocations: _allocations(shares),
      note: blankToNull(note),
    );
    return _api.cashReceiptRecord(body: body, idempotencyKey: key.keyFor(['cash', body.toJson()]));
  }

  Future<CashReceiptView> reverseCash(CashReceiptView receipt, String reason, CommandKey key) {
    final body = CashReceiptReverseRequest(reason: reason.trim());
    return _api.cashReceiptReverse(
      id: receipt.id!,
      body: body,
      idempotencyKey: key.keyFor(['cash-reverse', receipt.id, body.toJson()]),
    );
  }

  // Cheques

  Future<PageChunk<ChequeReceiptView>> cheques(String? next, {String? status, String? customerId}) async {
    final r = await _api.chequeReceiptList(size: pageSize, cursor: next, status: status, customerId: customerId);
    return PageChunk.fromCursor(r.items ?? const [], nextCursor: r.nextCursor);
  }

  Future<ChequeReceiptView> cheque(String id) => _api.chequeReceiptGet(id: id);

  Future<ChequeReceiptView> recordCheque({
    required String customerId,
    required int amount,
    required String chequeNumber,
    required LocalDate chequeDate,
    String? bankName,
    String? branch,
    LocalDate? receivedOn,
    String? claimId,
    String? note,
    required CommandKey key,
  }) {
    final body = ChequeReceiptRequest(
      customerId: customerId,
      amount: amount,
      chequeNumber: chequeNumber.trim(),
      chequeDate: chequeDate.toWire(),
      bankName: blankToNull(bankName),
      branch: blankToNull(branch),
      receivedOn: receivedOn?.toWire(),
      claimId: claimId,
      note: blankToNull(note),
    );
    return _api.chequeReceiptRecord(body: body, idempotencyKey: key.keyFor(['cheque', body.toJson()]));
  }

  Future<ChequeReceiptView> clearCheque(
    ChequeReceiptView cheque, {
    required String bankReference,
    LocalDate? clearedOn,
    List<InvoiceShare> shares = const [],
    required CommandKey key,
  }) {
    final body = ChequeClearRequest(
      bankReference: bankReference.trim(),
      clearedOn: clearedOn?.toWire(),
      allocations: _allocations(shares),
    );
    return _api.chequeReceiptClear(
      id: cheque.id!,
      body: body,
      idempotencyKey: key.keyFor(['cheque-clear', cheque.id, cheque.presentation, body.toJson()]),
    );
  }

  Future<ChequeReceiptView> returnCheque(
    ChequeReceiptView cheque, {
    required String reason,
    LocalDate? returnedOn,
    required CommandKey key,
  }) {
    final body = ChequeReturnRequest(reason: reason.trim(), returnedOn: returnedOn?.toWire());
    return _api.chequeReceiptReturnCheque(
      id: cheque.id!,
      body: body,
      idempotencyKey: key.keyFor(['cheque-return', cheque.id, cheque.presentation, body.toJson()]),
    );
  }

  Future<ChequeReceiptView> representCheque(ChequeReceiptView cheque, CommandKey key) => _api.chequeReceiptRepresent(
    id: cheque.id!,
    idempotencyKey: key.keyFor(['cheque-represent', cheque.id, cheque.presentation]),
  );

  // Bank

  Future<List<BankAccountView>> bankAccounts({bool includeArchived = false}) =>
      _api.bankAccountList(includeArchived: includeArchived);

  Future<BankAccountView> addBankAccount({
    required String name,
    String? bankName,
    String? last4,
    required CommandKey key,
  }) {
    final body = BankAccountRequest(
      name: name.trim(),
      bankName: blankToNull(bankName),
      accountLast4: blankToNull(last4),
    );
    return _api.bankAccountCreate(body: body, idempotencyKey: key.keyFor(['bank-account', body.toJson()]));
  }

  Future<BankAccountView> archiveBankAccount(BankAccountView account, CommandKey key) =>
      _api.bankAccountArchive(id: account.id!, idempotencyKey: key.keyFor(['bank-archive', account.id]));

  /// Starts a statement import into [bankAccountId]; the file then goes
  /// through the usual import steps (upload, check, import).
  Future<CreatedImport> startStatementImport(String bankAccountId, PickedCsv file, CommandKey key) {
    final body = CreateStatementImportRequest(
      bankAccountId: bankAccountId,
      fileName: file.name,
      sizeBytes: file.bytes.length,
    );
    return _api.statementImportCreate(body: body, idempotencyKey: key.keyFor(['statement', body.toJson()]));
  }

  Future<StatementImportView> statementImport(String id) => _api.statementImportGet(id: id);

  Future<PageChunk<BankCreditView>> bankCredits(
    String? next, {
    String? status,
    String? bankAccountId,
    String? importId,
    String? customerId,
  }) async {
    final r = await _api.bankCreditList(
      size: pageSize,
      cursor: next,
      status: status,
      bankAccountId: bankAccountId,
      importId: importId,
      customerId: customerId,
    );
    return PageChunk.fromCursor(r.items ?? const [], nextCursor: r.nextCursor);
  }

  Future<BankCreditView> bankCredit(String id) => _api.bankCreditGet(id: id);

  /// A credit that needed review is a credit of its own after all.
  Future<BankCreditView> confirmCredit(BankCreditView credit, String? note, CommandKey key) {
    final body = BankCreditConfirmRequest(note: blankToNull(note));
    return _api.bankCreditConfirm(
      id: credit.id!,
      body: body,
      idempotencyKey: key.keyFor(['credit-confirm', credit.id, body.toJson()]),
    );
  }

  /// A credit that needed review repeats [duplicateOfId].
  Future<BankCreditView> markDuplicate(BankCreditView credit, String duplicateOfId, String? note, CommandKey key) {
    final body = BankCreditDuplicateRequest(duplicateOfId: duplicateOfId, note: blankToNull(note));
    return _api.bankCreditMarkDuplicate(
      id: credit.id!,
      body: body,
      idempotencyKey: key.keyFor(['credit-duplicate', credit.id, body.toJson()]),
    );
  }

  /// Gives an unassigned credit to a customer, optionally applying parts to their invoices.
  Future<BankCreditView> assignCredit(
    BankCreditView credit, {
    required String customerId,
    String? claimId,
    List<InvoiceShare> shares = const [],
    required CommandKey key,
  }) {
    final body = BankCreditAssignRequest(customerId: customerId, claimId: claimId, allocations: _allocations(shares));
    return _api.bankCreditAssign(
      id: credit.id!,
      body: body,
      idempotencyKey: key.keyFor(['credit-assign', credit.id, credit.version, body.toJson()]),
    );
  }

  Future<BankCreditView> unassignCredit(BankCreditView credit, String reason, CommandKey key) {
    final body = BankCreditUnassignRequest(reason: reason.trim());
    return _api.bankCreditUnassign(
      id: credit.id!,
      body: body,
      idempotencyKey: key.keyFor(['credit-unassign', credit.id, credit.version, body.toJson()]),
    );
  }

  // All money

  Future<PageChunk<PaymentItemView>> payments(
    String? next, {
    String? source,
    String? settlement,
    String? customerId,
    bool? allocatable,
  }) async {
    final r = await _api.paymentList(
      size: pageSize,
      cursor: next,
      source: source,
      settlement: settlement,
      customerId: customerId,
      allocatable: allocatable,
    );
    return PageChunk.fromCursor(r.items ?? const [], nextCursor: r.nextCursor);
  }

  Future<PaymentDetailView> payment(String id) => _api.paymentGet(id: id);

  static List<AllocationRequest>? _allocations(List<InvoiceShare> shares) =>
      shares.isEmpty ? null : [for (final s in shares) AllocationRequest(invoiceId: s.invoiceId, amount: s.amount)];
}

String? blankToNull(String? text) {
  final trimmed = text?.trim();
  return trimmed == null || trimmed.isEmpty ? null : trimmed;
}

final paymentsRepositoryProvider = Provider<PaymentsRepository>(
  (ref) => PaymentsRepository(ref.watch(apiProvider).m09PaymentEvidenceReceipts, ref.watch(storageDioProvider)),
);

/// Opens the system file picker for a proof (photo or PDF); null if cancelled.
final proofPickerProvider = Provider<Future<PickedFile?> Function()>((ref) {
  return () async {
    final files = await FilePicker.pickFiles(type: FileType.custom, allowedExtensions: proofContentTypes.keys.toList());
    if (files.isEmpty) return null;
    final file = files.first;
    final extension = file.name.split('.').last.toLowerCase();
    return PickedFile(file.name, await file.xFile.readAsBytes(), proofContentTypes[extension] ?? 'application/pdf');
  };
});

FutureProvider<T> _detail<T>(Future<T> Function(PaymentsRepository r) load) => FutureProvider<T>((ref) {
  ref.watch(selectedBusinessProvider);
  return load(ref.watch(paymentsRepositoryProvider));
}, retry: noAutomaticRetry);

/// Detail providers, reloaded for each business.
final claimProvider = FutureProvider.family<PaymentClaimView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(paymentsRepositoryProvider).claim(id);
}, retry: noAutomaticRetry);

final cashReceiptProvider = FutureProvider.family<CashReceiptView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(paymentsRepositoryProvider).cashReceipt(id);
}, retry: noAutomaticRetry);

final chequeProvider = FutureProvider.family<ChequeReceiptView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(paymentsRepositoryProvider).cheque(id);
}, retry: noAutomaticRetry);

final bankCreditProvider = FutureProvider.family<BankCreditView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(paymentsRepositoryProvider).bankCredit(id);
}, retry: noAutomaticRetry);

final paymentProvider = FutureProvider.family<PaymentDetailView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(paymentsRepositoryProvider).payment(id);
}, retry: noAutomaticRetry);

/// The business's active bank accounts.
final bankAccountsProvider = _detail((r) => r.bankAccounts());

/// Every bank account, archived ones too (to name them on old credits).
final allBankAccountsProvider = _detail((r) => r.bankAccounts(includeArchived: true));
