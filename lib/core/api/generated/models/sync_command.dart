// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'sync_command.freezed.dart';
part 'sync_command.g.dart';

@Freezed()
abstract class SyncCommand with _$SyncCommand {
  const factory SyncCommand({
    /// the device's id for this command: 8-128 letters, digits, <code>. _ : -</code>
    String? clientCommandId,

    /// the version of the record the device last saw (updates, confirms, inspections)
    int? expectedVersion,

    /// when the action happened on the device
    DateTime? occurredAt,

    /// JSON object; see the operation description for its fields
    dynamic payload,
    String? type,
  }) = _SyncCommand;

  factory SyncCommand.fromJson(Map<String, Object?> json) => _$SyncCommandFromJson(json);
}
