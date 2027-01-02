import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/clients/m07_dispatch_returns_client.dart';
import '../../../core/api/generated/models/create_dispatch_request.dart';
import '../../../core/api/generated/models/dispatch_batch_pick_request.dart';
import '../../../core/api/generated/models/dispatch_cancel_request.dart';
import '../../../core/api/generated/models/dispatch_confirm_request.dart';
import '../../../core/api/generated/models/dispatch_line_request.dart';
import '../../../core/api/generated/models/dispatch_line_view.dart';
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
import '../../../core/sync/offline_reader.dart';
import '../../../core/sync/sync_store.dart';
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

/// A batch a line takes goods from, and how much in the line's unit.
class BatchPick {
  const BatchPick(this.number, this.quantity);

  final String number;
  final Decimal quantity;
}

/// A line of a dispatch being written: of an order line, or of a product.
class DispatchLineDraft {
  const DispatchLineDraft.ofOrder({required String this.orderLineId, required this.quantity, this.batches = const []})
    : productId = null,
      unit = null;

  const DispatchLineDraft.ofProduct({
    required String this.productId,
    required this.quantity,
    this.unit,
    this.batches = const [],
  }) : orderLineId = null;

  final String? orderLineId;
  final String? productId;

  /// In the order line's unit, or in [unit] (the base unit when null).
  final Decimal quantity;
  final String? unit;

  /// Adding up to [quantity]; empty to let confirmation take the batches
  /// that expire soonest.
  final List<BatchPick> batches;

  DispatchLineRequest toRequest() => DispatchLineRequest(
    orderLineId: orderLineId,
    productId: productId,
    quantity: quantity.toWire(),
    unit: unit,
    batches: batches.isEmpty
        ? null
        : [for (final b in batches) DispatchBatchPickRequest(batchNumber: b.number, quantity: b.quantity.toWire())],
  );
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
  DispatchRepository(this._api, {OfflineReader? offline}) : _offline = offline;

  final M07DispatchReturnsClient _api;

  /// Reads from the phone's copy when the server can't be reached.
  final OfflineReader? _offline;

  Future<T> _read<T>(Future<T> Function() fetch, Future<T?> Function(OfflineStore store) local) =>
      _offline?.read(fetch, local) ?? fetch();

  static const pageSize = 30;

  Future<PageChunk<DispatchSummary>> dispatches(String? next, {List<String>? statuses, String? query}) => _read(
    () async {
      final q = query?.trim();
      final result = await _api.dispatchList(
        size: pageSize,
        cursor: next,
        status: statuses == null || statuses.isEmpty ? null : [statuses.join(',')],
        q: q == null || q.isEmpty ? null : q,
      );
      return PageChunk.fromCursor(result.items ?? const [], nextCursor: result.nextCursor);
    },
    (store) async => localPage([
      for (final d in newestFirst(await store.all(SyncType.dispatch), 'createdAt'))
        if ((statuses == null || statuses.isEmpty || statuses.contains(d['status'])) &&
            matchesQuery(query, [d['number'], d['orderNumber'], nameOf(d['customer'])]))
          DispatchSummary.fromJson({...d, 'lineCount': (d['lines'] as List?)?.length ?? 0}),
    ]),
  );

  Future<DispatchView> dispatch(String id) => _read(
    () => _api.dispatchGet(id: id),
    (store) async => switch (await store.one(SyncType.dispatch, id)) {
      final json? => DispatchView.fromJson(json),
      null => null,
    },
  );

  /// A dispatch that is not for an order.
  Future<DispatchView> createDirect({
    required String customerId,
    required String godownId,
    required List<DispatchLineDraft> lines,
    required DispatchDetails details,
    required CommandKey key,
  }) async {
    final store = await _offline?.queueStore();
    if (store != null) {
      return _createDirectOffline(store, customerId: customerId, godownId: godownId, lines: lines, details: details);
    }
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
  Future<DispatchView> confirm(DispatchView dispatch, CommandKey key) async {
    final store = await _offline?.queueStore();
    if (store != null) {
      // Not shown as confirmed: stock is only checked once the server has it.
      await store.queue(
        type: SyncCommandType.dispatchConfirm,
        payload: {'dispatchId': dispatch.id},
        expectedVersion: dispatch.version,
        target: (SyncType.dispatch, dispatch.id!),
        label: dispatch.number ?? dispatch.customer?.name ?? '',
      );
      _offline!.queued();
      return dispatch;
    }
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

  /// Owner only: how many days before its expiry a batch is warned about.
  Future<DispatchSettings> updateNearExpiryDays(int days, CommandKey key) {
    final body = {'nearExpiryDays': days};
    return _api.dispatchUpdateSettings(body: body, idempotencyKey: key.keyFor(['settings', body]));
  }

  Future<PageChunk<ReturnSummary>> returns(String? next, {List<String>? statuses}) => _read(
    () async {
      final result = await _api.returnList(
        size: pageSize,
        cursor: next,
        status: statuses == null || statuses.isEmpty ? null : [statuses.join(',')],
      );
      return PageChunk.fromCursor(result.items ?? const [], nextCursor: result.nextCursor);
    },
    (store) async => localPage([
      for (final r in newestFirst(await store.all(SyncType.returned), 'receivedAt'))
        if (statuses == null || statuses.isEmpty || statuses.contains(r['status']))
          ReturnSummary.fromJson({...r, 'lineCount': (r['lines'] as List?)?.length ?? 0}),
    ]),
  );

  Future<ReturnView> returnOf(String id) => _read(
    () => _api.returnGet(id: id),
    (store) async => switch (await store.one(SyncType.returned, id)) {
      final json? => ReturnView.fromJson(json),
      null => null,
    },
  );

  /// Records goods received back; no stock moves until inspection.
  Future<ReturnView> recordReturn(
    DispatchView dispatch, {
    required Map<String, Decimal> quantities,
    String? note,
    String? creditNoteDecision,
    required CommandKey key,
  }) async {
    final store = await _offline?.queueStore();
    if (store != null) {
      return _recordReturnOffline(store, dispatch, quantities, _blankToNull(note), creditNoteDecision);
    }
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
  }) async {
    final store = await _offline?.queueStore();
    if (store != null) {
      // Nothing is restocked until the server has the inspection.
      await store.queue(
        type: SyncCommandType.returnInspect,
        payload: {
          'returnId': returned.id,
          'note': _blankToNull(note),
          'creditNoteDecision': creditNoteDecision,
          'lines': [
            for (final e in lines.entries)
              {
                'returnLineId': e.key,
                'restockQuantity': e.value.restock.toWire(),
                'writeOffReason': e.value.writeOffReason,
              },
          ],
        },
        expectedVersion: returned.version,
        target: (SyncType.returned, returned.id!),
        label: returned.number ?? returned.customer?.name ?? '',
      );
      _offline!.queued();
      return returned;
    }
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

extension on DispatchRepository {
  /// A direct dispatch made offline: the app chooses its id.
  Future<DispatchView> _createDirectOffline(
    OfflineStore store, {
    required String customerId,
    required String godownId,
    required List<DispatchLineDraft> lines,
    required DispatchDetails details,
  }) async {
    final id = newClientId();
    final customer = await store.one(SyncType.customer, customerId);
    final godown = await store.one(SyncType.godown, godownId);
    final now = store.now().toUtc().toIso8601String();
    final local = <String, Object?>{
      ...details.toJson(),
      'id': id,
      'status': 'DRAFT',
      'customer': {'id': customerId, 'name': customer?['name']},
      'godownId': godownId,
      'godownName': godown?['name'],
      'lines': [
        for (final (i, l) in lines.indexed)
          if (await store.one(SyncType.product, l.productId ?? '') case final product)
            {
              'id': 'local-${i + 1}',
              'line': i + 1,
              'productId': l.productId,
              'productName': product?['name'],
              'sku': product?['sku'],
              'baseUnit': product?['baseUnit'],
              'unit': l.unit ?? product?['baseUnit'],
              'quantity': l.quantity.toWire(),
            },
      ],
      'version': 0,
      'createdAt': now,
      'updatedAt': now,
    };
    await store.queue(
      type: SyncCommandType.dispatchDraftCreate,
      payload: {
        ...details.toJson(),
        'id': id,
        'customerId': customerId,
        'godownId': godownId,
        'lines': [for (final l in lines) l.toRequest().toJson()],
      },
      target: (SyncType.dispatch, id),
      local: local,
      label: customer?['name']?.toString() ?? '',
    );
    _offline!.queued();
    return DispatchView.fromJson(local);
  }

  /// A return recorded offline: shown as received, restocking nothing.
  Future<ReturnView> _recordReturnOffline(
    OfflineStore store,
    DispatchView dispatch,
    Map<String, Decimal> quantities,
    String? note,
    String? creditNoteDecision,
  ) async {
    final id = newClientId();
    final now = store.now().toUtc().toIso8601String();
    final byId = {for (final l in dispatch.lines ?? const <DispatchLineView>[]) l.id: l};
    final local = <String, Object?>{
      'id': id,
      'status': ReturnStatus.received,
      'customer': jsonOf(dispatch.customer?.toJson()),
      'dispatch': {'id': dispatch.id, 'number': dispatch.number},
      'godownId': dispatch.godownId,
      'godownName': dispatch.godownName,
      'note': note,
      'creditNoteDecision': creditNoteDecision,
      'receivedAt': now,
      'lines': [
        for (final (i, e) in quantities.entries.indexed)
          {
            'id': 'local-${i + 1}',
            'line': i + 1,
            'dispatchLineId': e.key,
            'productId': byId[e.key]?.productId,
            'productName': byId[e.key]?.productName,
            'sku': byId[e.key]?.sku,
            'baseUnit': byId[e.key]?.baseUnit,
            'unit': byId[e.key]?.unit,
            'quantity': e.value.toWire(),
          },
      ],
      'version': 0,
      'updatedAt': now,
    };
    await store.queue(
      type: SyncCommandType.returnRecord,
      payload: {
        'id': id,
        'dispatchId': dispatch.id,
        'note': note,
        'creditNoteDecision': creditNoteDecision,
        'lines': [
          for (final e in quantities.entries) {'dispatchLineId': e.key, 'quantity': e.value.toWire()},
        ],
      },
      target: (SyncType.returned, id),
      local: local,
      label: dispatch.number ?? dispatch.customer?.name ?? '',
    );
    _offline!.queued();
    return ReturnView.fromJson(local);
  }
}

final dispatchRepositoryProvider = Provider<DispatchRepository>(
  (ref) => DispatchRepository(ref.watch(apiProvider).m07DispatchReturns, offline: ref.watch(offlineReaderProvider)),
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

/// The business's dispatch settings (the reversal and near-expiry windows).
final dispatchSettingsProvider = FutureProvider<DispatchSettings>((ref) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(dispatchRepositoryProvider).settings();
}, retry: noAutomaticRetry);
