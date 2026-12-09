// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/page_response_audit_event_view.dart';

part 'm02_audit_client.g.dart';

@RestApi()
abstract class M02AuditClient {
  factory M02AuditClient(Dio dio, {String? baseUrl}) = _M02AuditClient;

  /// Lists audit events of the business, newest first, optionally filtered by resource and time.
  ///
  /// Lists audit events of the business, newest first, optionally filtered by resource and time.
  ///  Requires <code>AUDIT_READ</code>. <code>from</code> (inclusive) and <code>to</code> (exclusive) are ISO-8601.
  ///  instants such as <code>2026-11-25T00:00:00Z</code>.
  ///
  /// [page] - Zero-based page number.
  ///
  /// [size] - Page size, at most 100.
  @GET('/v1/audit-events')
  Future<PageResponseAuditEventView> auditList({
    @Query('page') int? page = 0,
    @Query('size') int? size = 20,
    @Query('resourceType') String? resourceType,
    @Query('resourceId') String? resourceId,
    @Query('from') String? from,
    @Query('to') String? to,
  });
}
