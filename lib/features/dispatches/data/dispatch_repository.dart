import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/clients/m07_dispatch_returns_client.dart';
import '../../../core/api/generated/models/create_dispatch_request.dart';
import '../../../core/api/generated/models/dispatch_cancel_request.dart';
import '../../../core/api/generated/models/dispatch_confirm_request.dart';
import '../../../core/api/generated/models/dispatch_line_request.dart';
import '../../../core/api/generated/models/dispatch_settings.dart';
import '../../../core/api/generated/models/dispatch_summary.dart';
import '../../../core/api/generated/models/dispatch_view.dart';
import '../../../core/api/generated/models/inspect_request.dart';
import '../../../core/api/generated/models/inspection_line_request.dart';
import '../../../core/api/generated/models/record_return_request.dart';
import '../../../core/api/generated/models/return_line_request.dart';
import '../../../core/api/generated/models/return_summary.dart';
import '../../../core/api/generated/models/return_view.dart';
import '../../../core/api/generated/models/reverse_line_request.dart';
import '../../../core/api/generated/models/reverse_request.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';

/// The most lines one dispatch may have.
const maxDispatchLines = 100;

/// Dispatch statuses, as the backend names them.
abstract final class DispatchStatus {
  static const draft = 'DRAFT';
  static const confirmed = 'CONFIRMED';
  static const reversed = 'REVERSED';
  static const cancelled = 'CANCELLED';
}

/// Why a draft dispatch was cancelled. [other] needs a note.
abstract final class DispatchCancelReason {
  static const notNeeded = 'NOT_NEEDED';
  static const duplicate = 'DUPLICATE';
  static const wrongDetails = 'WRONG_DETAILS';
  static const outOfStock = 'OUT_OF_STOCK';
  static const other = 'OTHER';

  static const all = [notNeeded, duplicate, wrongDetails, outOfStock, other];
}

/// Why a confirmed dispatch was reversed. [other] needs a note.
abstract final class ReversalReason {
  static const wrongEntry = 'WRONG_ENTRY';
  static const wrongCustomer = 'WRONG_CUSTOMER';
  static const wrongQuantity = 'WRONG_QUANTITY';
  static const notDelivered = 'NOT_DELIVERED';
  static const other = 'OTHER';

  static const all = [wrongEntry, wrongCustomer, wrongQuantity, notDelivered, other];
}

/// Return statuses.
abstract final class ReturnStatus {
  static const received = 'RECEIVED';
  static const inspected = 'INSPECTED';
}

/// Why returned goods that were not restocked were written off. [other] needs a note.
abstract final class WriteOffReason {
  static const damaged = 'DAMAGED';
  static const expired = 'EXPIRED';
  static const defective = 'DEFECTIVE';
  static const wrongItem = 'WRONG_ITEM';
  static const other = 'OTHER';

  static const all = [damaged, expired, defective, wrongItem, other];
}

/// Whether a return should get a credit note (decided by receivables later).
abstract final class CreditNoteDecision {
  static const pending = 'PENDING';
  static const required = 'REQUIRED';
  static const notRequired = 'NOT_REQUIRED';

  static const all = [pending, required, notRequired];
}

/// A line of a dispatch being written: of an order line, or of a product.
class DispatchLineDraft {
  const DispatchLineDraft.ofOrder({required String this.orderLineId, required this.quantity})
    : productId = null,
      unit = null;

  const DispatchLineDraft.ofProduct({required String this.productId, required this.quantity, this.unit})
    : orderLineId = null;

  final String? orderLineId;
  final String? productId;

  /// In the order line's unit, or in [unit] (the base unit when null).
  final Decimal quantity;
  final String? unit;

  DispatchLineRequest toRequest() =>
      DispatchLineRequest(orderLineId: orderLineId, productId: productId, quantity: quantity.toWire(), unit: unit);
}

/// The details of a dispatch the editor sends, besides its lines.
class DispatchDetails {
  const DispatchDetails({
    this.dispatchDate,
    this.vehicleNumber,
    this.driverName,
    this.driverPhone,
    this.transportReference,
    this.note,
  });

  /// Null: the date it is confirmed.
  final LocalDate? dispatchDate;
  final String? vehicleNumber;
  final String? driverName;
  final String? driverPhone;
  final String? transportReference;
  final String? note;

  Map<String, Object?> toJson() => {
    'dispatchDate': dispatchDate?.toWire(),
    'vehicleNumber': vehicleNumber,
    'driverName': driverName,
    'driverPhone': driverPhone,
    'transportReference': transportReference,
    'note': note,
  };
}

/// Dispatches and returns (backend module M07). A draft moves no stock;
/// confirming posts the stock movements and adds the quantities to the
/// order. A confirmed dispatch is never edited: it is reversed (within the
/// business's window) or goods come back as a return, restocked only after
/// inspection. Commands carry an `Idempotency-Key`; changes carry `version`.
class DispatchRepository {
  DispatchRepository(this._api);

  final M07DispatchReturnsClient _api;

  static const pageSize = 30;

  Future<PageChunk<DispatchSummary>> dispatches(String? next, {List<String>? statuses, String? query}) async {
    final q = query?.trim();
    final result = await _api.dispatchList(
      size: pageSize,
      cursor: next,
      status: statuses == null || statuses.isEmpty ? null : [statuses.join(',')],
      q: q == null || q.isEmpty ? null : q,
    );
    return PageChunk.fromCursor(result.items ?? const [], nextCursor: result.nextCursor);
  }

  Future<DispatchView> dispatch(String id) => _api.dispatchGet(id: id);

  /// A dispatch that is not for an order.
  Future<DispatchView> createDirect({
    required String customerId,
    required String godownId,
    required List<DispatchLineDraft> lines,
    required DispatchDetails details,
    required CommandKey key,
  }) {
    final body = CreateDispatchRequest(
      customerId: customerId,
      godownId: godownId,
      lines: [for (final l in lines) l.toRequest()],
      dispatchDate: details.dispatchDate?.toWire(),
      vehicleNumber: details.vehicleNumber,
      driverName: details.driverName,
      driverPhone: details.driverPhone,
      transportReference: details.transportReference,
      note: details.note,
    );
    return _api.dispatchCreate(body: body, idempotencyKey: key.keyFor(['dispatch', body.toJson()]));
  }

  /// Replaces a draft's details and lines (an order's dispatch keeps the
  /// order's customer and godown).
  Future<DispatchView> updateDraft(
    DispatchView dispatch, {
    String? customerId,
    String? godownId,
    required List<DispatchLineDraft> lines,
    required DispatchDetails details,
    required CommandKey key,
  }) {
    final body = <String, Object?>{
      if (dispatch.orderId == null && customerId != null) 'customerId': customerId,
      if (dispatch.orderId == null && godownId != null) 'godownId': godownId,
      ...details.toJson(),
      'lines': [for (final l in lines) l.toRequest().toJson()],
      'version': dispatch.version,
    };
    return _api.dispatchUpdate(
      id: dispatch.id!,
      body: body,
      idempotencyKey: key.keyFor(['dispatch', dispatch.id, body]),
    );
  }

  /// Posts the stock movements; nothing is posted when stock or the order's
  /// remaining quantity falls short.
  Future<DispatchView> confirm(DispatchView dispatch, CommandKey key) {
    final body = DispatchConfirmRequest(version: dispatch.version!);
    return _api.dispatchConfirm(
      id: dispatch.id!,
      body: body,
      idempotencyKey: key.keyFor(['confirm', dispatch.id, body.toJson()]),
    );
  }

  Future<DispatchView> cancel(DispatchView dispatch, {required String reason, String? note, required CommandKey key}) {
    final body = DispatchCancelRequest(reason: reason, note: _blankToNull(note));
    return _api.dispatchCancel(
      id: dispatch.id!,
      body: body,
      idempotencyKey: key.keyFor(['cancel', dispatch.id, body.toJson()]),
    );
  }

  /// Gives back [quantities] (by dispatch line id, in each line's unit), or
  /// everything neither reversed nor returned when null.
  Future<DispatchView> reverse(
    DispatchView dispatch, {
    required String reason,
    String? note,
    Map<String, Decimal>? quantities,
    required CommandKey key,
  }) {
    final body = ReverseRequest(
      reason: reason,
      note: _blankToNull(note),
      lines: quantities == null
          ? null
          : [for (final e in quantities.entries) ReverseLineRequest(dispatchLineId: e.key, quantity: e.value.toWire())],
    );
    return _api.dispatchReverse(
      id: dispatch.id!,
      body: body,
      idempotencyKey: key.keyFor(['reverse', dispatch.id, body.toJson()]),
    );
  }

  Future<DispatchSettings> settings() => _api.dispatchSettings();

  /// Owner only: days after confirmation a dispatch may be reversed, null for no limit.
  Future<DispatchSettings> updateSettings(int? reversalWindowDays, CommandKey key) {
    final body = {'reversalWindowDays': reversalWindowDays};
    return _api.dispatchUpdateSettings(body: body, idempotencyKey: key.keyFor(['settings', body]));
  }

  Future<PageChunk<ReturnSummary>> returns(String? next, {List<String>? statuses}) async {
    final result = await _api.returnList(
      size: pageSize,
      cursor: next,
      status: statuses == null || statuses.isEmpty ? null : [statuses.join(',')],
    );
    return PageChunk.fromCursor(result.items ?? const [], nextCursor: result.nextCursor);
  }

  Future<ReturnView> returnOf(String id) => _api.returnGet(id: id);

  /// Records goods received back; no stock moves until inspection.
  Future<ReturnView> recordReturn(
    DispatchView dispatch, {
    required Map<String, Decimal> quantities,
    String? note,
    String? creditNoteDecision,
    required CommandKey key,
  }) {
    final body = RecordReturnRequest(
      dispatchId: dispatch.id!,
      note: _blankToNull(note),
      creditNoteDecision: creditNoteDecision,
      lines: [for (final e in quantities.entries) ReturnLineRequest(dispatchLineId: e.key, quantity: e.value.toWire())],
    );
    return _api.returnRecord(body: body, idempotencyKey: key.keyFor(['return', body.toJson()]));
  }

  /// Decides every line once: how much goes back into stock, and why the
  /// rest is written off.
  Future<ReturnView> inspect(
    ReturnView returned, {
    required Map<String, ({Decimal restock, String? writeOffReason})> lines,
    String? note,
    String? creditNoteDecision,
    required CommandKey key,
  }) {
    final body = InspectRequest(
      version: returned.version!,
      note: _blankToNull(note),
      creditNoteDecision: creditNoteDecision,
      lines: [
        for (final e in lines.entries)
          InspectionLineRequest(
            returnLineId: e.key,
            restockQuantity: e.value.restock.toWire(),
            writeOffReason: e.value.writeOffReason,
          ),
      ],
    );
    return _api.returnInspect(
      id: returned.id!,
      body: body,
      idempotencyKey: key.keyFor(['inspect', returned.id, body.toJson()]),
    );
  }

  static String? _blankToNull(String? text) {
    final trimmed = text?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

final dispatchRepositoryProvider = Provider<DispatchRepository>(
  (ref) => DispatchRepository(ref.watch(apiProvider).m07DispatchReturns),
);

/// One dispatch, reloaded for each business.
final dispatchProvider = FutureProvider.family<DispatchView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(dispatchRepositoryProvider).dispatch(id);
}, retry: noAutomaticRetry);

/// One return, reloaded for each business.
final returnProvider = FutureProvider.family<ReturnView, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(dispatchRepositoryProvider).returnOf(id);
}, retry: noAutomaticRetry);

/// The business's dispatch settings (the reversal window).
final dispatchSettingsProvider = FutureProvider<DispatchSettings>((ref) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(dispatchRepositoryProvider).settings();
}, retry: noAutomaticRetry);
