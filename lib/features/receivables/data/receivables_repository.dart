import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m08_invoices_receivables_client.dart';
import '../../../core/api/generated/models/credit_adjustment_request.dart';
import '../../../core/api/generated/models/credit_note_request.dart';
import '../../../core/api/generated/models/credit_view.dart';
import '../../../core/api/generated/models/decision_request.dart';
import '../../../core/api/generated/models/invoice_charge_request.dart';
import '../../../core/api/generated/models/invoice_request.dart';
import '../../../core/api/generated/models/invoice_suggestion.dart';
import '../../../core/api/generated/models/invoice_summary.dart';
import '../../../core/api/generated/models/invoice_view.dart';
import '../../../core/api/generated/models/link_request.dart';
import '../../../core/api/generated/models/resolve_review_request.dart';
import '../../../core/api/generated/models/statement.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';

/// Invoice statuses: open while something is outstanding.
abstract final class InvoiceStatus {
  static const open = 'OPEN';
  static const settled = 'SETTLED';
}

/// An invoice proper, or a customer's opening balance kept as one.
abstract final class InvoiceKind {
  static const invoice = 'INVOICE';
  static const openingBalance = 'OPENING_BALANCE';
}

/// Whether a dispatch reversal flagged an invoice for review.
abstract final class ReviewStatus {
  static const none = 'NONE';
  static const needsReview = 'NEEDS_REVIEW';
}

/// Credit notes and receivable adjustments: both lower what a customer owes
/// once approved.
enum CreditKind {
  creditNote('CREDIT_NOTE'),
  adjustment('ADJUSTMENT');

  const CreditKind(this.json);

  final String json;

  static CreditKind? fromJson(String? json) => values.where((k) => k.json == json).firstOrNull;
}

/// Credit and adjustment statuses: they count only once approved.
abstract final class CreditStatus {
  static const pending = 'PENDING_APPROVAL';
  static const approved = 'APPROVED';
  static const rejected = 'REJECTED';
}

/// Why a credit note is given. [other] needs a note.
abstract final class CreditNoteReason {
  static const salesReturn = 'SALES_RETURN';
  static const priceCorrection = 'PRICE_CORRECTION';
  static const qualityClaim = 'QUALITY_CLAIM';
  static const scheme = 'SCHEME';
  static const other = 'OTHER';

  static const all = [salesReturn, priceCorrection, qualityClaim, scheme, other];
}

/// What an adjustment of an invoice is. [writeOff] needs a note.
abstract final class AdjustmentType {
  static const tds = 'TDS';
  static const discount = 'DISCOUNT';
  static const writeOff = 'WRITE_OFF';
  static const roundOff = 'ROUND_OFF';

  static const all = [tds, discount, writeOff, roundOff];
}

/// Invoice charge types.
abstract final class ChargeType {
  static const tax = 'TAX';
  static const other = 'OTHER';
}

/// A charge on an external invoice, in paise.
typedef InvoiceCharge = ({String type, String? label, int amount});

/// An invoice made outside DispatchPay (e.g. in Tally), recorded when a
/// dispatch is linked to it. `total = goods - discount + charges`.
class ExternalInvoice {
  const ExternalInvoice({
    required this.number,
    required this.invoiceDate,
    this.dueDate,
    required this.goodsAmount,
    this.discountAmount = 0,
    this.charges = const [],
    this.note,
  });

  final String number;
  final LocalDate invoiceDate;

  /// Null: the customer's payment terms decide.
  final LocalDate? dueDate;
  final int goodsAmount;
  final int discountAmount;
  final List<InvoiceCharge> charges;
  final String? note;

  int get total => goodsAmount - discountAmount + charges.fold(0, (sum, c) => sum + c.amount);

  InvoiceRequest toRequest() => InvoiceRequest(
    number: number,
    invoiceDate: invoiceDate.toWire(),
    dueDate: dueDate?.toWire(),
    goodsAmount: goodsAmount,
    discountAmount: discountAmount,
    charges: [for (final c in charges) InvoiceChargeRequest(type: c.type, label: c.label, amount: c.amount)],
    note: note,
  );
}

/// Invoices, credit notes, adjustments and statements (backend module M08).
/// Invoices are recorded by linking dispatches to them (or come from
/// imports and opening balances); issuing invoices is a later backend
/// module. Credit notes and adjustments wait for approval. Commands carry
/// an `Idempotency-Key`.
class ReceivablesRepository {
  ReceivablesRepository(this._api);

  final M08InvoicesReceivablesClient _api;

  static const pageSize = 30;

  Future<PageChunk<InvoiceSummary>> invoices(
    String? next, {
    String? status,
    bool overdue = false,
    bool? needsReview,
    String? kind,
    String? query,
    String? customerId,
  }) async {
    final q = query?.trim();
    final result = await _api.invoiceList(
      size: pageSize,
      cursor: next,
      status: status,
      overdue: overdue,
      needsReview: needsReview,
      kind: kind,
      q: q == null || q.isEmpty ? null : q,
      customerId: customerId,
    );
    return PageChunk.fromCursor(result.items ?? const [], nextCursor: result.nextCursor);
  }

  Future<InvoiceView> invoice(String id) => _api.invoiceGet(id: id);

  /// What a dispatch is worth at its order's prices, and the invoices already linked to it.
  Future<InvoiceSuggestion> suggestion(String dispatchId) => _api.invoiceSuggest(id: dispatchId);

  /// Links a confirmed dispatch to an existing invoice of the same customer.
  Future<InvoiceView> linkExisting(String dispatchId, String invoiceId, CommandKey key) {
    final body = LinkRequest(invoiceId: invoiceId);
    return _api.invoiceLink(id: dispatchId, body: body, idempotencyKey: key.keyFor(['link', dispatchId, invoiceId]));
  }

  /// Records an invoice made outside DispatchPay and links the dispatch to it.
  Future<InvoiceView> linkNew(String dispatchId, ExternalInvoice invoice, CommandKey key) {
    final body = LinkRequest(invoice: invoice.toRequest());
    return _api.invoiceLink(
      id: dispatchId,
      body: body,
      idempotencyKey: key.keyFor(['link', dispatchId, body.toJson()]),
    );
  }

  /// Clears the review flag a reversed dispatch raised, saying what was done.
  Future<InvoiceView> resolveReview(InvoiceView invoice, String note, CommandKey key) {
    final body = ResolveReviewRequest(note: note.trim());
    return _api.invoiceResolveReview(
      id: invoice.id!,
      body: body,
      idempotencyKey: key.keyFor(['review', invoice.id, invoice.version, body.toJson()]),
    );
  }

  /// The customer's statement between [from] and [to] (both optional).
  Future<Statement> statement(String customerId, {LocalDate? from, LocalDate? to}) =>
      _api.invoiceStatement(id: customerId, from: from?.toWire(), to: to?.toWire());

  Future<PageChunk<CreditView>> credits(CreditKind kind, String? next, {String? status, String? invoiceId}) async {
    final result = switch (kind) {
      CreditKind.creditNote => await _api.creditListCreditNotes(
        size: pageSize,
        cursor: next,
        status: status,
        invoiceId: invoiceId,
      ),
      CreditKind.adjustment => await _api.creditListAdjustments(
        size: pageSize,
        cursor: next,
        status: status,
        invoiceId: invoiceId,
      ),
    };
    return PageChunk.fromCursor(result.items ?? const [], nextCursor: result.nextCursor);
  }

  Future<CreditView> credit(CreditKind kind, String id) => switch (kind) {
    CreditKind.creditNote => _api.creditGetCreditNote(id: id),
    CreditKind.adjustment => _api.creditGetAdjustment(id: id),
  };

  /// A credit note, pending approval: against an invoice, or on account when
  /// [invoiceId] is null; [returnId] ties it to returned goods.
  Future<CreditView> createCreditNote({
    required String customerId,
    String? invoiceId,
    String? returnId,
    required String reason,
    required int amount,
    LocalDate? date,
    String? note,
    required CommandKey key,
  }) {
    final body = CreditNoteRequest(
      customerId: customerId,
      invoiceId: invoiceId,
      returnId: returnId,
      reason: reason,
      amount: amount,
      date: date?.toWire(),
      note: _blankToNull(note),
    );
    return _api.creditCreateCreditNote(body: body, idempotencyKey: key.keyFor(['credit-note', body.toJson()]));
  }

  /// An adjustment of an invoice (TDS, discount, write-off, round-off), pending approval.
  Future<CreditView> createAdjustment({
    required String invoiceId,
    required String type,
    required int amount,
    LocalDate? date,
    String? note,
    required CommandKey key,
  }) {
    final body = CreditAdjustmentRequest(
      invoiceId: invoiceId,
      type: type,
      amount: amount,
      date: date?.toWire(),
      note: _blankToNull(note),
    );
    return _api.creditCreateAdjustment(body: body, idempotencyKey: key.keyFor(['adjustment', body.toJson()]));
  }

  /// Approves or rejects a pending credit note or adjustment.
  Future<CreditView> decide(CreditView credit, {required bool approve, String? note, required CommandKey key}) {
    final kind = CreditKind.fromJson(credit.kind?.json) ?? CreditKind.creditNote;
    final body = DecisionRequest(note: _blankToNull(note));
    final idempotencyKey = key.keyFor([approve ? 'approve' : 'reject', credit.id, body.toJson()]);
    return switch ((kind, approve)) {
      (CreditKind.creditNote, true) => _api.creditApproveCreditNote(
        id: credit.id!,
        body: body,
        idempotencyKey: idempotencyKey,
      ),
      (CreditKind.creditNote, false) => _api.creditRejectCreditNote(
        id: credit.id!,
        body: body,
        idempotencyKey: idempotencyKey,
      ),
      (CreditKind.adjustment, true) => _api.creditApproveAdjustment(
        id: credit.id!,
        body: body,
        idempotencyKey: idempotencyKey,
      ),
      (CreditKind.adjustment, false) => _api.creditRejectAdjustment(
        id: credit.id!,
        body: body,
        idempotencyKey: idempotencyKey,
      ),
    };
  }

  static String? _blankToNull(String? text) {
    final trimmed = text?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

final receivablesRepositoryProvider = Provider<ReceivablesRepository>(
  (ref) => ReceivablesRepository(ref.watch(apiProvider).m08InvoicesReceivables),
);

/// One invoice, reloaded for each business.
final invoiceProvider = FutureProvider.family<InvoiceView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(receivablesRepositoryProvider).invoice(id);
}, retry: noAutomaticRetry);

/// One credit note or adjustment, reloaded for each business.
final creditProvider = FutureProvider.family<CreditView, (CreditKind, String)>((ref, key) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(receivablesRepositoryProvider).credit(key.$1, key.$2);
}, retry: noAutomaticRetry);

/// What a dispatch is worth and its linked invoices, reloaded for each business.
final invoiceSuggestionProvider = FutureProvider.family<InvoiceSuggestion, String>((ref, dispatchId) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(receivablesRepositoryProvider).suggestion(dispatchId);
}, retry: noAutomaticRetry);
