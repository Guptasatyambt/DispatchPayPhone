import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m10_matching_allocation_client.dart';
import '../../../core/api/generated/models/allocate_request.dart';
import '../../../core/api/generated/models/allocation_detail_view.dart';
import '../../../core/api/generated/models/allocation_outcome_view.dart';
import '../../../core/api/generated/models/allocation_request.dart';
import '../../../core/api/generated/models/allocation_reverse_request.dart';
import '../../../core/api/generated/models/candidates_view.dart';
import '../../../core/api/generated/models/customer_advance_view.dart';
import '../../../core/api/generated/models/decision_view.dart';
import '../../../core/api/generated/models/matching_decision_request.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';
import '../../payments/data/payments_repository.dart';

/// Why the backend proposes an invoice for some money.
abstract final class MatchRule {
  static const claimHint = 'CLAIM_HINT';
  static const invoiceReference = 'INVOICE_REFERENCE';
  static const oldestOpen = 'OLDEST_OPEN';
  static const amountEqual = 'AMOUNT_EQUAL';
}

abstract final class MatchStrength {
  static const strong = 'STRONG';
  static const weak = 'WEAK';
}

abstract final class AllocationState {
  static const active = 'ACTIVE';
  static const reversed = 'REVERSED';
}

/// What an advance or an allocation applies: received money or a credit note on account.
abstract final class AdvanceType {
  static const payment = 'PAYMENT';
  static const creditNote = 'CREDIT_NOTE';
}

/// Matching and allocation (backend module M10): the invoices proposed for
/// some money and the decisions on them, applying money or credit notes on
/// account to open invoices, and taking an application back. Commands carry
/// an `Idempotency-Key`; applying more than is left answers
/// `409 OVER_ALLOCATION`, so two people applying the same money at once never
/// apply it twice.
class AllocationsRepository {
  AllocationsRepository(this._api);

  final M10MatchingAllocationClient _api;

  static const pageSize = 30;

  /// [recordId] is the cash receipt, cheque or bank credit.
  Future<CandidatesView> candidates(String recordId) => _api.matchingCandidates(id: recordId);

  Future<List<DecisionView>> decisions(String recordId) => _api.matchingDecisions(id: recordId);

  /// Applies [amount] (the suggestion when null) of the money to the proposed invoice.
  Future<DecisionView> approve(String recordId, String invoiceId, {int? amount, required CommandKey key}) {
    final body = MatchingDecisionRequest(decision: 'APPROVE', invoiceId: invoiceId, amount: amount);
    return _api.matchingDecide(
      id: recordId,
      body: body,
      idempotencyKey: key.keyFor(['match', recordId, body.toJson()]),
    );
  }

  Future<DecisionView> reject(String recordId, String invoiceId, String reason, CommandKey key) {
    final body = MatchingDecisionRequest(decision: 'REJECT', invoiceId: invoiceId, reason: reason.trim());
    return _api.matchingDecide(
      id: recordId,
      body: body,
      idempotencyKey: key.keyFor(['match', recordId, body.toJson()]),
    );
  }

  /// Applies parts of a money record to the customer's open invoices.
  Future<AllocationOutcomeView> allocatePayment(
    String recordId,
    List<InvoiceShare> shares, {
    LocalDate? on,
    String? note,
    required CommandKey key,
  }) {
    final body = _request(shares, on, note);
    return _api.allocationAllocatePayment(
      id: recordId,
      body: body,
      idempotencyKey: key.keyFor(['allocate', recordId, body.toJson()]),
    );
  }

  /// Applies an advance (money or a credit note on account) to open invoices.
  Future<AllocationOutcomeView> allocateAdvance(
    String advanceId,
    List<InvoiceShare> shares, {
    LocalDate? on,
    String? note,
    required CommandKey key,
  }) {
    final body = _request(shares, on, note);
    return _api.allocationAllocateAdvance(
      id: advanceId,
      body: body,
      idempotencyKey: key.keyFor(['allocate-advance', advanceId, body.toJson()]),
    );
  }

  Future<PageChunk<AllocationDetailView>> allocations(
    String? next, {
    String? status,
    String? invoiceId,
    String? customerId,
    String? fromId,
  }) async {
    final r = await _api.allocationList(
      size: pageSize,
      cursor: next,
      status: status,
      invoiceId: invoiceId,
      customerId: customerId,
      fromId: fromId,
    );
    return PageChunk.fromCursor(r.items ?? const [], nextCursor: r.nextCursor);
  }

  Future<AllocationDetailView> allocation(String id) => _api.allocationGet(id: id);

  Future<AllocationDetailView> reverse(AllocationDetailView allocation, String reason, CommandKey key) {
    final body = AllocationReverseRequest(reason: reason.trim());
    return _api.allocationReverse(
      id: allocation.id!,
      body: body,
      idempotencyKey: key.keyFor(['allocation-reverse', allocation.id, body.toJson()]),
    );
  }

  Future<PageChunk<CustomerAdvanceView>> advances(String? next, {String? customerId, String? type}) async {
    final r = await _api.allocationAdvances(size: pageSize, cursor: next, customerId: customerId, type: type);
    return PageChunk.fromCursor(r.items ?? const [], nextCursor: r.nextCursor);
  }

  static AllocateRequest _request(List<InvoiceShare> shares, LocalDate? on, String? note) => AllocateRequest(
    allocatedOn: on?.toWire(),
    allocations: [for (final s in shares) AllocationRequest(invoiceId: s.invoiceId, amount: s.amount)],
    note: blankToNull(note),
  );
}

final allocationsRepositoryProvider = Provider<AllocationsRepository>(
  (ref) => AllocationsRepository(ref.watch(apiProvider).m10MatchingAllocation),
);

/// The invoices proposed for a money record, reloaded for each business.
final candidatesProvider = FutureProvider.family<CandidatesView, String>((ref, recordId) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(allocationsRepositoryProvider).candidates(recordId);
}, retry: noAutomaticRetry);

final decisionsProvider = FutureProvider.family<List<DecisionView>, String>((ref, recordId) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(allocationsRepositoryProvider).decisions(recordId);
}, retry: noAutomaticRetry);

final allocationProvider = FutureProvider.family<AllocationDetailView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(allocationsRepositoryProvider).allocation(id);
}, retry: noAutomaticRetry);
