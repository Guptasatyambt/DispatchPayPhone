// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/create_import_request.dart';
import '../models/created_import.dart';
import '../models/error_report.dart';
import '../models/import_view.dart';

part 'm04_imports_client.g.dart';

@RestApi()
abstract class M04ImportsClient {
  factory M04ImportsClient(Dio dio, {String? baseUrl}) = _M04ImportsClient;

  /// Starts an import and returns a short-lived upload URL for the file; requires <code>IMPORT_MANAGE</code>.
  ///
  /// Starts an import and returns a short-lived upload URL for the file; requires <code>IMPORT_MANAGE</code>.
  ///  Returns <code>201</code>. Upload exactly <code>sizeBytes</code> bytes, then call <code>validate</code>.
  @POST('/v1/imports')
  Future<CreatedImport> importCreate({
    @Body() required CreateImportRequest body,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// The import with a page of its staged rows; <code>errorsOnly</code> lists only rows with errors.
  ///
  /// The import with a page of its staged rows; <code>errorsOnly</code> lists only rows with errors.
  ///
  /// [page] - Zero-based page number.
  ///
  /// [size] - Page size, at most 100.
  @GET('/v1/imports/{id}')
  Future<ImportView> importGet({
    @Path('id') required String id,
    @Query('errorsOnly') bool? errorsOnly = false,
    @Query('page') int? page = 0,
    @Query('size') int? size = 20,
  });

  /// Queues an all-or-nothing commit of a validated import; requires <code>IMPORT_MANAGE</code>.
  ///
  /// Queues an all-or-nothing commit of a validated import; requires <code>IMPORT_MANAGE</code>. Returns.
  ///  <code>202</code>; poll the import for the result. Rows with errors → <code>IMPORT_COMMIT_UNAVAILABLE</code>.
  @POST('/v1/imports/{id}/commit')
  Future<ImportView> importCommit({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
  });

  /// A short-lived download link for the CSV of rows with errors.
  ///
  /// A short-lived download link for the CSV of rows with errors.
  @GET('/v1/imports/{id}/errors')
  Future<ErrorReport> importErrors({
    @Path('id') required String id,
  });

  /// Queues validation of the uploaded file; requires <code>IMPORT_MANAGE</code>.
  ///
  /// Queues validation of the uploaded file; requires <code>IMPORT_MANAGE</code>. Returns <code>202</code>; poll the.
  ///  import for the result. Not uploaded yet → <code>409 FILE_NOT_UPLOADED</code>; already validated → <code>409</code>.
  @POST('/v1/imports/{id}/validate')
  Future<ImportView> importValidate({
    @Path('id') required String id,
    @Header('Idempotency-Key') String? idempotencyKey,
  });
}
