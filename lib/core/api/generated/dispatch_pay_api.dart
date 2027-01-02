// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';

import 'clients/m10_matching_allocation_client.dart';
import 'clients/m00_platform_client.dart';
import 'clients/m02_audit_client.dart';
import 'clients/m01_identity_access_client.dart';
import 'clients/m09_payment_evidence_receipts_client.dart';
import 'clients/m08_invoices_receivables_client.dart';
import 'clients/m03_godowns_products_customers_client.dart';
import 'clients/m13_reports_exports_reminders_client.dart';
import 'clients/m07_dispatch_returns_client.dart';
import 'clients/m04_imports_client.dart';
import 'clients/m06_sales_orders_client.dart';
import 'clients/m05_stock_ledger_client.dart';
import 'clients/m12_offline_sync_client.dart';
import 'clients/m11_voice_commands_client.dart';

/// DispatchPay API `vv1`.
///
/// Backend API of DispatchPay, modules M00–M13. Pick a module in the definition selector above, or **All modules**.
///
/// ## Conventions (M00).
///
/// - **Authentication**: `Authorization: Bearer <access token>` on every endpoint except `POST /v1/auth/otp/request`, `/v1/auth/otp/verify`, `/v1/auth/token/refresh` and `GET /v1/app/config`. Sign-up and sign-in are the same flow: a code sent to the email. Access tokens last 15 minutes; refresh with the refresh token. Revoked sessions get `401` immediately.
/// - **Profile**: a mobile is required (not verified) before any business use. Until it is added with `PUT /v1/iam/me/mobile`, business-scoped endpoints, creating a business and accepting an invitation answer `403 PROFILE_INCOMPLETE`.
/// - **Tenant selection**: business-scoped endpoints require `X-Business-Id`. Missing → `422 BUSINESS_NOT_SELECTED`; a business you do not belong to → `404 NOT_FOUND`; suspended membership → `403 MEMBERSHIP_SUSPENDED`. Permissions are checked per request.
/// - **Idempotency**: mutating commands take an `Idempotency-Key` header. The same key with the same body replays the stored response with `Idempotency-Replayed: true`; a different body → `409 IDEMPOTENCY_KEY_REUSED`. Failed commands are not stored.
/// - **Errors**: `application/problem+json` (RFC 9457) with `code`, `correlationId`, `timestamp` and, for validation, `errors[]`. `401` unauthenticated, `403` access denied, `404` not found (also for other tenants' resources), `409` conflicts and stale `version`, `410` gone, `422` validation, `426` app update required, `429` rate limited (with `Retry-After`).
/// - **App version**: the app sends `X-App-Build` (its build number, the `+N` of its version)             and `X-App-Platform` (`android`) on every request. A build below the platform's minimum             gets `426 APP_UPDATE_REQUIRED` before any authentication or business check, with             `minSupportedBuild`, `latestBuild` and `storeUrl` in the body. Requests without the header             are served; an unknown platform is treated as `android`. `GET /v1/app/config` is public             and never answers `426`.
/// - **Correlation**: send `X-Correlation-Id` (8–64 chars of `[A-Za-z0-9._-]`) or one is generated; it is echoed on every response and error body.
/// - **Pagination**: offset lists take `page` (zero-based) and `size` (default 20, max 100); cursor lists take `cursor` and `size` and return `nextCursor`.
/// - **Concurrency**: updates carry the resource `version`; a stale one → `409`.
/// - **Time and money**: instants are UTC ISO-8601; dates are ISO `yyyy-MM-dd`; money is integer paise (a JSON number); quantities, unit factors and percentages are decimal strings such as `"12.5"` (up to 13 integer and 6 fractional digits, never exponent notation), so clients keep full precision. Requests may send them as strings or numbers.
/// - **Status codes**: creating commands return `201`, other commands `200`, even where this document lists only `200`.
///
class DispatchPayApi {
  DispatchPayApi(Dio dio, {String? baseUrl}) : _dio = dio, _baseUrl = baseUrl;

  final Dio _dio;
  final String? _baseUrl;

  static String get version => 'v1';

  M10MatchingAllocationClient? _m10MatchingAllocation;
  M00PlatformClient? _m00Platform;
  M02AuditClient? _m02Audit;
  M01IdentityAccessClient? _m01IdentityAccess;
  M09PaymentEvidenceReceiptsClient? _m09PaymentEvidenceReceipts;
  M08InvoicesReceivablesClient? _m08InvoicesReceivables;
  M03GodownsProductsCustomersClient? _m03GodownsProductsCustomers;
  M13ReportsExportsRemindersClient? _m13ReportsExportsReminders;
  M07DispatchReturnsClient? _m07DispatchReturns;
  M04ImportsClient? _m04Imports;
  M06SalesOrdersClient? _m06SalesOrders;
  M05StockLedgerClient? _m05StockLedger;
  M12OfflineSyncClient? _m12OfflineSync;
  M11VoiceCommandsClient? _m11VoiceCommands;

  M10MatchingAllocationClient get m10MatchingAllocation =>
      _m10MatchingAllocation ??= M10MatchingAllocationClient(_dio, baseUrl: _baseUrl);

  M00PlatformClient get m00Platform => _m00Platform ??= M00PlatformClient(_dio, baseUrl: _baseUrl);

  M02AuditClient get m02Audit => _m02Audit ??= M02AuditClient(_dio, baseUrl: _baseUrl);

  M01IdentityAccessClient get m01IdentityAccess =>
      _m01IdentityAccess ??= M01IdentityAccessClient(_dio, baseUrl: _baseUrl);

  M09PaymentEvidenceReceiptsClient get m09PaymentEvidenceReceipts =>
      _m09PaymentEvidenceReceipts ??= M09PaymentEvidenceReceiptsClient(_dio, baseUrl: _baseUrl);

  M08InvoicesReceivablesClient get m08InvoicesReceivables =>
      _m08InvoicesReceivables ??= M08InvoicesReceivablesClient(_dio, baseUrl: _baseUrl);

  M03GodownsProductsCustomersClient get m03GodownsProductsCustomers =>
      _m03GodownsProductsCustomers ??= M03GodownsProductsCustomersClient(_dio, baseUrl: _baseUrl);

  M13ReportsExportsRemindersClient get m13ReportsExportsReminders =>
      _m13ReportsExportsReminders ??= M13ReportsExportsRemindersClient(_dio, baseUrl: _baseUrl);

  M07DispatchReturnsClient get m07DispatchReturns =>
      _m07DispatchReturns ??= M07DispatchReturnsClient(_dio, baseUrl: _baseUrl);

  M04ImportsClient get m04Imports => _m04Imports ??= M04ImportsClient(_dio, baseUrl: _baseUrl);

  M06SalesOrdersClient get m06SalesOrders => _m06SalesOrders ??= M06SalesOrdersClient(_dio, baseUrl: _baseUrl);

  M05StockLedgerClient get m05StockLedger => _m05StockLedger ??= M05StockLedgerClient(_dio, baseUrl: _baseUrl);

  M12OfflineSyncClient get m12OfflineSync => _m12OfflineSync ??= M12OfflineSyncClient(_dio, baseUrl: _baseUrl);

  M11VoiceCommandsClient get m11VoiceCommands => _m11VoiceCommands ??= M11VoiceCommandsClient(_dio, baseUrl: _baseUrl);
}
