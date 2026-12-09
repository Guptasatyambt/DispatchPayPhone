// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'audit_change.freezed.dart';
part 'audit_change.g.dart';

/// One field's value before and after a mutation; <code>null</code> where the field did not exist.
@Freezed()
abstract class AuditChange with _$AuditChange {
  const factory AuditChange({
    dynamic after,
    dynamic before,
  }) = _AuditChange;
  
  factory AuditChange.fromJson(Map<String, Object?> json) => _$AuditChangeFromJson(json);
}
