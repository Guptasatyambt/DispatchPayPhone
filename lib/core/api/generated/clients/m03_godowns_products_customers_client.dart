// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/create_customer_request.dart';
import '../models/create_godown_request.dart';
import '../models/create_product_request.dart';
import '../models/customer_add_alias_request.dart';
import '../models/customer_detail.dart';
import '../models/godown_view.dart';
import '../models/page_response_customer_summary.dart';
import '../models/page_response_godown_view.dart';
import '../models/page_response_product_summary.dart';
import '../models/product_add_alias_request.dart';
import '../models/product_batch_view.dart';
import '../models/product_detail.dart';
import '../models/replace_conversions_request.dart';
import '../models/update_godown_request.dart';

part 'm03_godowns_products_customers_client.g.dart';

@RestApi()
abstract class M03GodownsProductsCustomersClient {
  factory M03GodownsProductsCustomersClient(Dio dio, {String? baseUrl}) = _M03GodownsProductsCustomersClient;

  /// Search by name, phone or approved alias (<code>q</code>).
  ///
  /// Search by name, phone or approved alias (<code>q</code>).
  ///
  /// [page] - Zero-based page number.
  ///
  /// [size] - Page size, at most 100.
  @GET('/v1/customers')
  Future<PageResponseCustomerSummary> customerSearch({
    @Query('page') int? page = 0,
    @Query('size') int? size = 20,
    @Query('q') String? q,
  });

  /// Creates a customer; requires <code>CUSTOMER_MANAGE</code>, plus <code>CUSTOMER_RECEIVABLES_READ</code> for credit.
  ///  terms and <code>INVOICE_MANAGE</code> for an opening balance.
  ///
  /// Creates a customer; requires <code>CUSTOMER_MANAGE</code>, plus <code>CUSTOMER_RECEIVABLES_READ</code> for credit.
  ///  terms and <code>INVOICE_MANAGE</code> for an opening balance. Returns <code>201</code>; a duplicate username is <code>409</code>.
  @POST('/v1/customers')
  Future<CustomerDetail> customerCreate({
    @Body() required CreateCustomerRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a customer with its aliases; requires <code>CUSTOMER_READ</code>.
  ///
  /// Returns a customer with its aliases; requires <code>CUSTOMER_READ</code>. Receivable figures appear only with <code>CUSTOMER_RECEIVABLES_READ</code>.
  @GET('/v1/customers/{id}')
  Future<CustomerDetail> customerGet({@Path('id') required String id});

  /// Omitted fields are left unchanged; <code>null</code> clears an optional field (everything except.
  ///  <code>username</code> and <code>name</code>).
  ///
  /// Omitted fields are left unchanged; <code>null</code> clears an optional field (everything except.
  ///  <code>username</code> and <code>name</code>). <code>version</code> is required.
  ///
  /// [body] - JSON object; see the operation description for its fields.
  @PATCH('/v1/customers/{id}')
  Future<CustomerDetail> customerUpdate({
    @Path('id') required String id,
    @Body() required dynamic body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Adds an alias the customer can be matched by; requires <code>CUSTOMER_MANAGE</code>.
  ///
  /// Adds an alias the customer can be matched by; requires <code>CUSTOMER_MANAGE</code>. Returns <code>201</code>; a repeated alias is <code>409</code>.
  @POST('/v1/customers/{id}/aliases')
  Future<CustomerDetail> customerAddAlias({
    @Path('id') required String id,
    @Body() required CustomerAddAliasRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists the godowns of the business; open to every member.
  ///
  /// Lists the godowns of the business; open to every member.
  ///
  /// [page] - Zero-based page number.
  ///
  /// [size] - Page size, at most 100.
  @GET('/v1/godowns')
  Future<PageResponseGodownView> godownList({@Query('page') int? page = 0, @Query('size') int? size = 20});

  /// Creates a godown; requires <code>GODOWN_MANAGE</code>.
  ///
  /// Creates a godown; requires <code>GODOWN_MANAGE</code>. Returns <code>201</code>; a duplicate name is <code>409</code>.
  @POST('/v1/godowns')
  Future<GodownView> godownCreate({
    @Body() required CreateGodownRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Renames a godown; requires <code>GODOWN_MANAGE</code> and the current <code>version</code> (stale → <code>409</code>).
  ///
  /// Renames a godown; requires <code>GODOWN_MANAGE</code> and the current <code>version</code> (stale → <code>409</code>).
  @PATCH('/v1/godowns/{id}')
  Future<GodownView> godownUpdate({
    @Path('id') required String id,
    @Body() required UpdateGodownRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Search by SKU, name or approved alias (<code>q</code>); inactive products only with <code>includeInactive</code>.
  ///
  /// Search by SKU, name or approved alias (<code>q</code>); inactive products only with <code>includeInactive</code>.
  ///
  /// [page] - Zero-based page number.
  ///
  /// [size] - Page size, at most 100.
  @GET('/v1/products')
  Future<PageResponseProductSummary> productSearch({
    @Query('includeInactive') bool? includeInactive = false,
    @Query('page') int? page = 0,
    @Query('size') int? size = 20,
    @Query('q') String? q,
  });

  /// Creates a product; requires <code>PRODUCT_MANAGE</code> (and <code>PRODUCT_COST_READ</code> to set.
  ///  <code>buyingPrice</code>).
  ///
  /// Creates a product; requires <code>PRODUCT_MANAGE</code> (and <code>PRODUCT_COST_READ</code> to set.
  ///  <code>buyingPrice</code>). Returns <code>201</code>; a duplicate SKU is <code>409</code>. A buying price above.
  ///  the price is saved and listed in <code>warnings</code>.
  @POST('/v1/products')
  Future<ProductDetail> productCreate({
    @Body() required CreateProductRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Returns a product with its aliases and unit conversions; requires <code>PRODUCT_READ</code>.
  ///
  /// Returns a product with its aliases and unit conversions; requires <code>PRODUCT_READ</code>.
  @GET('/v1/products/{id}')
  Future<ProductDetail> productGet({@Path('id') required String id});

  /// Omitted fields are left unchanged; <code>null</code> clears <code>brand</code>, <code>packSize</code>,.
  ///  <code>price</code> or <code>buyingPrice</code>.
  ///
  /// Omitted fields are left unchanged; <code>null</code> clears <code>brand</code>, <code>packSize</code>,.
  ///  <code>price</code> or <code>buyingPrice</code>. <code>baseUnit</code> may only repeat the current unit.
  ///  <code>batchTracked</code> changes only while the product has no stock (<code>409</code> otherwise).
  ///  <code>version</code> is required.
  ///
  /// [body] - JSON object; see the operation description for its fields.
  @PATCH('/v1/products/{id}')
  Future<ProductDetail> productUpdate({
    @Path('id') required String id,
    @Body() required dynamic body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Adds an alias the product can be matched by; requires <code>PRODUCT_MANAGE</code>.
  ///
  /// Adds an alias the product can be matched by; requires <code>PRODUCT_MANAGE</code>. Returns <code>201</code>; a repeated alias is <code>409</code>.
  @POST('/v1/products/{id}/aliases')
  Future<ProductDetail> productAddAlias({
    @Path('id') required String id,
    @Body() required ProductAddAliasRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Replaces all conversions; each <code>factor</code> is the number of base units in one <code>unit</code>.
  ///
  /// Replaces all conversions; each <code>factor</code> is the number of base units in one <code>unit</code>.
  @PUT('/v1/products/{id}/unit-conversions')
  Future<ProductDetail> productReplaceConversions({
    @Path('id') required String id,
    @Body() required ReplaceConversionsRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// Lists the product's batches, soonest expiry first; requires <code>PRODUCT_READ</code>.
  ///
  /// Lists the product's batches, soonest expiry first; requires <code>PRODUCT_READ</code>.
  @GET('/v1/products/{productId}/batches')
  Future<List<ProductBatchView>> productBatchList({@Path('productId') required String productId});

  /// Corrects a batch; requires <code>PRODUCT_MANAGE</code> (and <code>PRODUCT_COST_READ</code> for.
  ///  <code>buyingPrice</code>).
  ///
  /// Corrects a batch; requires <code>PRODUCT_MANAGE</code> (and <code>PRODUCT_COST_READ</code> for.
  ///  <code>buyingPrice</code>). Omitted fields stay; <code>null</code> clears <code>manufactureDate</code> or.
  ///  <code>buyingPrice</code>. <code>version</code> is required.
  ///
  /// [body] - JSON object; see the operation description for its fields.
  @PATCH('/v1/products/{productId}/batches/{batchId}')
  Future<ProductBatchView> productBatchUpdate({
    @Path('productId') required String productId,
    @Path('batchId') required String batchId,
    @Body() required dynamic body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });
}
