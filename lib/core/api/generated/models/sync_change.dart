// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'sync_change_op.dart';
import 'sync_change_type.dart';

part 'sync_change.freezed.dart';
part 'sync_change.g.dart';

/// One record to store (<code>UPSERT</code>, with <code>data</code>) or drop (<code>DELETE</code>); or.
///  <code>SCOPE_CHANGED</code> (no type or id): drop the whole cache and resync from a snapshot.
@Freezed()
abstract class SyncChange with _$SyncChange {
  const factory SyncChange({
    /// the record as its own GET endpoint returns it
    dynamic data,
    String? id,
    SyncChangeOp? op,
    SyncChangeType? type,
  }) = _SyncChange;

  factory SyncChange.fromJson(Map<String, Object?> json) => _$SyncChangeFromJson(json);
}
