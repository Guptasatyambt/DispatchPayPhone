// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_summary.freezed.dart';
part 'audit_summary.g.dart';

/// Who did what to a resource and when, without the changes themselves.
@Freezed()
abstract class AuditSummary with _$AuditSummary {
  const factory AuditSummary({
    String? action,
    String? actorMembershipId,
    String? actorType,
    DateTime? occurredAt,
  }) = _AuditSummary;
  
  factory AuditSummary.fromJson(Map<String, Object?> json) => _$AuditSummaryFromJson(json);
}
