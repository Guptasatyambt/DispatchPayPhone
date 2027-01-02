import 'dart:convert';

import 'package:decimal/decimal.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/clients/m05_stock_ledger_client.dart';
import '../../../core/api/generated/models/balance_view.dart';
import '../../../core/api/generated/models/batch_balance_view.dart';
import '../../../core/api/generated/models/inward_request.dart';
import '../../../core/api/generated/models/movement_view.dart';
import '../../../core/api/generated/models/product_summary.dart';
import '../../../core/api/generated/models/stock_adjustment_request.dart';
import '../../../core/api/generated/models/stock_document_view.dart';
import '../../../core/api/generated/models/stock_line_request.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/db/app_database.dart';
import '../../../core/format/local_date.dart';
import '../../../core/sync/offline_reader.dart';
import '../../../core/sync/sync_store.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';

/// Kinds of stock movement, as the backend names them.
abstract final class MovementType {
  static const opening = 'OPENING';
  static const inward = 'INWARD';
  static const adjustment = 'ADJUSTMENT';
  static const dispatch = 'DISPATCH';
  static const dispatchReversal = 'DISPATCH_REVERSAL';
  static const salesReturn = 'RETURN';

  static const all = [opening, inward, adjustment, dispatch, dispatchReversal, salesReturn];
}

/// Why stock was adjusted. [other] needs a note.
abstract final class AdjustmentReason {
  static const damage = 'DAMAGE';
  static const loss = 'LOSS';
  static const theft = 'THEFT';
  static const expiry = 'EXPIRY';
  static const countCorrection = 'COUNT_CORRECTION';
  static const other = 'OTHER';

  static const all = [damage, loss, theft, expiry, countCorrection, other];

  /// Reasons that can only take stock away; a count correction or "other"
  /// may also add.
  static bool onlyRemoves(String reason) => const [damage, loss, theft, expiry].contains(reason);
}

/// The batch a line of a batch-tracked product is about. An existing batch
/// is named by its number alone; a new one (receiving only) needs its expiry.
class StockBatch {
  const StockBatch(this.number, {this.manufactureDate, this.expiryDate, this.buyingPrice});

  final String number;
  final LocalDate? manufactureDate;
  final LocalDate? expiryDate;

  /// Paise per base unit; null for the product's own.
  final int? buyingPrice;
}

/// One line of a stock document being written: a product, how much and in
/// which unit. For adjustments the quantity is signed (negative removes).
class StockLine {
  const StockLine({required this.productId, required this.quantity, this.unit, this.batch});

  final String productId;
  final Decimal quantity;

  /// Null for the product's base unit.
  final String? unit;

  /// Only, and always, for batch-tracked products.
  final StockBatch? batch;

  StockLineRequest toRequest() => StockLineRequest(
    productId: productId,
    quantity: quantity.toWire(),
    unit: unit,
    batchNumber: batch?.number,
    manufactureDate: batch?.manufactureDate?.toWire(),
    expiryDate: batch?.expiryDate?.toWire(),
    buyingPrice: batch?.buyingPrice,
  );
}

/// An inward queued on this phone, read back so that one the server refused
/// can be looked at and corrected.
class QueuedInward {
  const QueuedInward(this.command, this.body, this.products);

  final QueuedCommand command;
  final InwardRequest body;

  /// The product of each line; its name is null when the phone no longer has it.
  final List<ProductSummary> products;

  bool get opening => body.source == MovementType.opening;

  static Future<QueuedInward> read(OfflineStore store, QueuedCommand command) async {
    final body = InwardRequest.fromJson((jsonDecode(command.payloadJson) as Map).cast<String, Object?>());
    return QueuedInward(command, body, [
      for (final line in body.lines)
        switch (await store.one(SyncType.product, line.productId)) {
          final json? => ProductSummary.fromJson(json),
          null => ProductSummary(id: line.productId, baseUnit: line.unit, batchTracked: line.batchNumber != null),
        },
    ]);
  }
}

/// Most lines one document may carry.
const maxStockLines = 100;

/// The stock ledger (backend module M05): balances per godown and product,
/// the movement history, and the two documents that change stock by hand,
/// inward (including opening stock) and adjustments. Every posting carries
/// an `Idempotency-Key`, so a retry never posts twice.
class StockRepository {
  StockRepository(this._api, {OfflineReader? offline}) : _offline = offline;

  final M05StockLedgerClient _api;

  /// Queues an inward while offline.
  final OfflineReader? _offline;

  static const balancePageSize = 50;
  static const movementPageSize = 30;

  Future<PageChunk<BalanceView>> balances(
    String? next, {
    String? godownId,
    String? productId,
    bool nonZero = false,
  }) async {
    final page = int.parse(next ?? '0');
    final result = await _api.stockBalances(
      page: page,
      size: balancePageSize,
      godownId: godownId,
      productId: productId,
      nonZero: nonZero,
    );
    return PageChunk.fromPage(result.items ?? const [], page: page, totalPages: result.totalPages ?? 0);
  }

  /// Stock of each batch per godown, by godown and SKU, then soonest expiry.
  Future<PageChunk<BatchBalanceView>> batchBalances(
    String? next, {
    String? godownId,
    String? productId,
    bool nonZero = false,
  }) async {
    final page = int.parse(next ?? '0');
    final result = await _api.stockBatchBalances(
      page: page,
      size: balancePageSize,
      godownId: godownId,
      productId: productId,
      nonZero: nonZero,
    );
    return PageChunk.fromPage(result.items ?? const [], page: page, totalPages: result.totalPages ?? 0);
  }

  Future<PageChunk<MovementView>> movements(
    String? next, {
    String? godownId,
    String? productId,
    String? batchId,
    String? type,
  }) async {
    final result = await _api.stockMovements(
      size: movementPageSize,
      godownId: godownId,
      productId: productId,
      batchId: batchId,
      type: type,
      cursor: next,
    );
    return PageChunk.fromCursor(result.items ?? const [], nextCursor: result.nextCursor);
  }

  /// Receives stock into a godown. [opening] posts the first stock of each
  /// product there instead, refused once that pair has any movement.
  Future<StockDocumentView> inward({
    required String godownId,
    required List<StockLine> lines,
    required bool opening,
    String? reference,
    String? note,
    required CommandKey key,
  }) async {
    final body = InwardRequest(
      godownId: godownId,
      lines: [for (final l in lines) l.toRequest()],
      source: opening ? MovementType.opening : MovementType.inward,
      reference: _blankToNull(reference),
      note: _blankToNull(note),
    );
    final store = await _offline?.queueStore();
    if (store != null) {
      // No balances yet: the server posts it (and checks it) once it arrives.
      final id = 'local-${newClientId()}';
      await store.queue(
        type: SyncCommandType.stockInward,
        payload: jsonOf(body.toJson())!,
        target: ('STOCK_DOCUMENT', id),
        label: (await store.one(SyncType.godown, godownId))?['name']?.toString() ?? '',
      );
      _offline!.queued();
      return StockDocumentView(id: id);
    }
    return _api.stockInward(body: body, idempotencyKey: key.keyFor(['inward', body.toJson()]));
  }

  /// Corrects stock with a reason; quantities are signed.
  Future<StockDocumentView> adjust({
    required String godownId,
    required List<StockLine> lines,
    required String reason,
    String? note,
    required CommandKey key,
  }) {
    final body = StockAdjustmentRequest(
      godownId: godownId,
      lines: [for (final l in lines) l.toRequest()],
      reason: reason,
      note: _blankToNull(note),
    );
    return _api.stockAdjust(body: body, idempotencyKey: key.keyFor(['adjust', body.toJson()]));
  }

  static String? _blankToNull(String? text) {
    final trimmed = text?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

final stockRepositoryProvider = Provider<StockRepository>(
  (ref) => StockRepository(ref.watch(apiProvider).m05StockLedger, offline: ref.watch(offlineReaderProvider)),
);

/// What a godown has of each batch of a product, by batch id; batches it
/// has none of are left out.
final batchStockProvider = FutureProvider.autoDispose
    .family<Map<String, Decimal>, ({String godownId, String productId})>((ref, of) async {
      ref.watch(selectedBusinessProvider);
      final repository = ref.watch(stockRepositoryProvider);
      final stock = <String, Decimal>{};
      String? next;
      do {
        final chunk = await repository.batchBalances(
          next,
          godownId: of.godownId,
          productId: of.productId,
          nonZero: true,
        );
        for (final b in chunk.items) {
          final quantity = b.quantity.toDecimalOrNull();
          if (b.batch?.id case final id? when quantity != null) stock[id] = quantity;
        }
        next = chunk.next;
      } while (next != null);
      return stock;
    }, retry: noAutomaticRetry);
