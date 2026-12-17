// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'command_error.dart';
import 'command_result_status.dart';

part 'command_result.freezed.dart';
part 'command_result.g.dart';

@Freezed()
abstract class CommandResult with _$CommandResult {
  const factory CommandResult({
    String? clientCommandId,
    CommandError? error,

    /// the outcome stored when the same command was applied before
    bool? replayed,
    String? resourceId,

    /// <code>ORDER</code>, <code>DISPATCH</code>, <code>RETURN</code>, <code>STOCK_DOCUMENT</code> or <code>VOICE_COMMAND</code>
    String? resourceType,

    /// JSON object; see the operation description for its fields
    dynamic result,
    CommandResultStatus? status,
    String? type,
  }) = _CommandResult;

  factory CommandResult.fromJson(Map<String, Object?> json) => _$CommandResultFromJson(json);
}
