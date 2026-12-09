// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'audit_change.dart';

part 'audit_event_view.freezed.dart';
part 'audit_event_view.g.dart';

@Freezed()
abstract class AuditEventView with _$AuditEventView {
  const factory AuditEventView({
    String? action,
    String? actorMembershipId,
    String? actorType,
    String? approverMembershipId,
    Map<String, AuditChange>? changes,
    String? correlationId,
    String? id,
    String? initiatorMembershipId,
    DateTime? occurredAt,
    String? resourceId,
    String? resourceType,
    String? source,
  }) = _AuditEventView;
  
  factory AuditEventView.fromJson(Map<String, Object?> json) => _$AuditEventViewFromJson(json);
}
