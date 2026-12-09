// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'audit_event_view.dart';

part 'page_response_audit_event_view.freezed.dart';
part 'page_response_audit_event_view.g.dart';

/// Stable page envelope; never serialize Spring Data's <code>Page</code> directly.
@Freezed()
abstract class PageResponseAuditEventView with _$PageResponseAuditEventView {
  const factory PageResponseAuditEventView({
    List<AuditEventView>? items,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
  }) = _PageResponseAuditEventView;
  
  factory PageResponseAuditEventView.fromJson(Map<String, Object?> json) => _$PageResponseAuditEventViewFromJson(json);
}
