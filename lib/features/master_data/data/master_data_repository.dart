import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m03_godowns_products_customers_client.dart';
import '../../../core/api/generated/clients/m08_invoices_receivables_client.dart';
import '../../../core/api/generated/models/conversion_request.dart';
import '../../../core/api/generated/models/create_customer_request.dart';
import '../../../core/api/generated/models/create_godown_request.dart';
import '../../../core/api/generated/models/create_product_request.dart';
import '../../../core/api/generated/models/customer_add_alias_request.dart';
import '../../../core/api/generated/models/customer_detail.dart';
import '../../../core/api/generated/models/customer_summary.dart';
import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/generated/models/invoice_opening_balance_request.dart';
import '../../../core/api/generated/models/product_add_alias_request.dart';
import '../../../core/api/generated/models/product_batch_view.dart';
import '../../../core/api/generated/models/product_detail.dart';
import '../../../core/api/generated/models/product_summary.dart';
import '../../../core/api/generated/models/product_warning.dart';
import '../../../core/api/generated/models/replace_conversions_request.dart';
import '../../../core/api/generated/models/update_godown_request.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/sync/offline_copy.dart';
import '../../../core/sync/offline_reader.dart';
import '../../../core/sync/sync_store.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';

/// Godowns, products and customers (backend module M03).
///
/// Every command takes the [CommandKey] of the form or button that sends it,
/// so a retry after a lost response is replayed by the backend instead of
/// creating a second record.
class MasterDataRepository {
  MasterDataRepository(this._api, this._receivables, {OfflineReader? offline}) : _offline = offline;

  final M03GodownsProductsCustomersClient _api;
  final M08InvoicesReceivablesClient _receivables;

  /// Reads from the phone's copy when the server can't be reached.
  final OfflineReader? _offline;

  Future<T> _read<T>(Future<T> Function() fetch, Future<T?> Function(OfflineStore store) local) =>
      _offline?.read(fetch, local) ?? fetch();

  static const pageSize = 30;

  // Godowns ------------------------------------------------------------------

  /// The godowns in the member's scope (owner: all; worker: assigned ones).
  Future<PageChunk<GodownView>> godowns(String? next) => _read(() async {
    final page = int.parse(next ?? '0');
    final result = await _api.godownList(page: page, size: pageSize);
    return PageChunk.fromPage(result.items ?? const [], page: page, totalPages: result.totalPages ?? 0);
  }, (store) async => localPage([for (final g in byName(await store.all(SyncType.godown))) GodownView.fromJson(g)]));

  /// Every godown in the member's scope (owner: all), by name.
  Future<List<GodownView>> allGodowns() async {
    final all = <GodownView>[];
    String? next;
    do {
      final chunk = await godowns(next);
      all.addAll(chunk.items);
      next = chunk.next;
    } while (next != null);
    return all;
  }

  Future<GodownView> createGodown(String name, CommandKey key) {
    final body = CreateGodownRequest(name: name.trim());
    return _api.godownCreate(body: body, idempotencyKey: key.keyFor(body.toJson()));
  }

  Future<GodownView> renameGodown(GodownView godown, String name, CommandKey key) {
    final body = UpdateGodownRequest(name: name.trim(), version: godown.version!);
    return _api.godownUpdate(id: godown.id!, body: body, idempotencyKey: key.keyFor([godown.id, body.toJson()]));
  }

  // Products -----------------------------------------------------------------

  /// Search by SKU, name or approved alias; exact matches first.
  Future<PageChunk<ProductSummary>> products(String? next, {String? query, bool includeInactive = false}) => _read(
    () async {
      final page = int.parse(next ?? '0');
      final result = await _api.productSearch(
        q: _query(query),
        includeInactive: includeInactive,
        page: page,
        size: pageSize,
      );
      return PageChunk.fromPage(result.items ?? const [], page: page, totalPages: result.totalPages ?? 0);
    },
    (store) async => localPage([
      for (final p in byName(await store.all(SyncType.product)))
        if ((includeInactive || p['status'] == 'ACTIVE') &&
            matchesQuery(query, [p['sku'], p['name'], p['brand'], ...aliasesOf(p)]))
          ProductSummary.fromJson(p),
    ]),
  );

  Future<ProductDetail> product(String id) => _read(
    () => _api.productGet(id: id),
    (store) async => switch (await store.one(SyncType.product, id)) {
      final json? => ProductDetail.fromJson(json),
      null => null,
    },
  );

  Future<ProductDetail> createProduct(CreateProductRequest body, CommandKey key) =>
      _api.productCreate(body: body, idempotencyKey: key.keyFor(body.toJson()));

  /// [changes] holds only the fields that changed (`null` clears brand, pack
  /// size, price or buying price); see [patchOf].
  Future<ProductDetail> updateProduct(ProductDetail product, Map<String, Object?> changes, CommandKey key) {
    final body = {...changes, 'version': product.version};
    return _api.productUpdate(id: product.id!, body: body, idempotencyKey: key.keyFor([product.id, body]));
  }

  Future<ProductDetail> addProductAlias(String productId, String alias, CommandKey key) {
    final body = ProductAddAliasRequest(alias: alias.trim());
    return _api.productAddAlias(id: productId, body: body, idempotencyKey: key.keyFor([productId, body.toJson()]));
  }

  /// Replaces every conversion of the product.
  Future<ProductDetail> replaceConversions(ProductDetail product, List<ConversionRequest> conversions, CommandKey key) {
    final body = ReplaceConversionsRequest(conversions: conversions, version: product.version!);
    return _api.productReplaceConversions(
      id: product.id!,
      body: body,
      idempotencyKey: key.keyFor([product.id, body.toJson()]),
    );
  }

  /// Every batch of the product, soonest expiry first. Not part of offline
  /// sync; [productBatchesProvider] keeps the last list seen.
  Future<List<ProductBatchView>> productBatches(String productId) => _api.productBatchList(productId: productId);

  /// Corrects a batch; [changes] holds only the fields that changed (`null`
  /// clears the manufacture date or buying price); see [patchOf].
  Future<ProductBatchView> updateBatch(
    String productId,
    ProductBatchView batch,
    Map<String, Object?> changes,
    CommandKey key,
  ) {
    final body = {...changes, 'version': batch.version};
    return _api.productBatchUpdate(
      productId: productId,
      batchId: batch.id!,
      body: body,
      idempotencyKey: key.keyFor([batch.id, body]),
    );
  }

  // Customers ----------------------------------------------------------------

  /// Search by username, name, phone or approved alias; exact matches first.
  Future<PageChunk<CustomerSummary>> customers(String? next, {String? query}) => _read(
    () async {
      final page = int.parse(next ?? '0');
      final result = await _api.customerSearch(q: _query(query), page: page, size: pageSize);
      return PageChunk.fromPage(result.items ?? const [], page: page, totalPages: result.totalPages ?? 0);
    },
    (store) async => localPage([
      for (final c in byName(await store.all(SyncType.customer)))
        if (matchesQuery(query, [c['name'], c['username'], c['phone'], c['contactPerson'], ...aliasesOf(c)]))
          CustomerSummary.fromJson(c),
    ]),
  );

  Future<CustomerDetail> customer(String id) => _read(
    () => _api.customerGet(id: id),
    (store) async => switch (await store.one(SyncType.customer, id)) {
      final json? => CustomerDetail.fromJson(json),
      null => null,
    },
  );

  Future<CustomerDetail> createCustomer(CreateCustomerRequest body, CommandKey key) =>
      _api.customerCreate(body: body, idempotencyKey: key.keyFor(body.toJson()));

  Future<CustomerDetail> updateCustomer(CustomerDetail customer, Map<String, Object?> changes, CommandKey key) {
    final body = {...changes, 'version': customer.version};
    return _api.customerUpdate(id: customer.id!, body: body, idempotencyKey: key.keyFor([customer.id, body]));
  }

  Future<CustomerDetail> addCustomerAlias(String customerId, String alias, CommandKey key) {
    final body = CustomerAddAliasRequest(alias: alias.trim());
    return _api.customerAddAlias(id: customerId, body: body, idempotencyKey: key.keyFor([customerId, body.toJson()]));
  }

  /// What an existing customer already owed before receivables were kept
  /// here. New customers give it when they are created.
  Future<void> addOpeningBalance(String customerId, int paise, LocalDate asOf, CommandKey key) async {
    final body = InvoiceOpeningBalanceRequest(amount: paise, asOfDate: asOf.toWire());
    await _receivables.invoiceOpeningBalance(
      id: customerId,
      body: body,
      idempotencyKey: key.keyFor([customerId, body.toJson()]),
    );
  }

  static String? _query(String? query) {
    final trimmed = query?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }
}

final masterDataRepositoryProvider = Provider<MasterDataRepository>((ref) {
  final api = ref.watch(apiProvider);
  return MasterDataRepository(
    api.m03GodownsProductsCustomers,
    api.m08InvoicesReceivables,
    offline: ref.watch(offlineReaderProvider),
  );
});

/// The fields of [after] whose value differs from [before]: the body of a
/// PATCH, where omitted fields stay unchanged and `null` clears a field.
Map<String, Object?> patchOf(Map<String, Object?> before, Map<String, Object?> after) => {
  for (final entry in after.entries)
    if (before[entry.key] != entry.value) entry.key: entry.value,
};

/// One product, reloaded for each business (never another tenant's).
final productProvider = FutureProvider.family<ProductDetail, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(masterDataRepositoryProvider).product(id);
}, retry: noAutomaticRetry);

/// The batches of one product, reloaded for each business.
/// A product's batches; offline, as last seen on this phone (an error when
/// never seen). Buying prices are not kept: access to them may be taken away.
final productBatchesProvider = FutureProvider.autoDispose.family<List<ProductBatchView>, String>((ref, id) {
  final businessId = ref.watch(selectedBusinessProvider);
  final repository = ref.watch(masterDataRepositoryProvider);
  return withOfflineCopy(
    ref,
    key: 'product-batches/$id',
    businessId: businessId ?? '',
    fetch: () => repository.productBatches(id),
    toJson: (batches) => {
      'batches': [for (final b in batches) b.copyWith(cost: null, warnings: null).toJson()],
    },
    fromJson: (json) => [
      for (final b in json['batches']! as List) ProductBatchView.fromJson((b as Map).cast<String, Object?>()),
    ],
  );
}, retry: noAutomaticRetry);

/// Whether the backend warns that the buying price is above the selling price.
bool hasHighCost(List<ProductWarning>? warnings) =>
    warnings?.any((w) => w.code == 'BUYING_PRICE_ABOVE_SELLING_PRICE') ?? false;

/// One customer, reloaded for each business (never another tenant's).
final customerProvider = FutureProvider.family<CustomerDetail, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(masterDataRepositoryProvider).customer(id);
}, retry: noAutomaticRetry);

/// Every godown in the member's scope, for choosing one: the owner sees all,
/// a worker only the godowns they work in.
final allGodownsProvider = FutureProvider<List<GodownView>>((ref) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(masterDataRepositoryProvider).allGodowns();
}, retry: noAutomaticRetry);
