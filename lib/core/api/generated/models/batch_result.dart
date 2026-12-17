// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'command_result.dart';

part 'batch_result.freezed.dart';
part 'batch_result.g.dart';

@Freezed()
abstract class BatchResult with _$BatchResult {
  const factory BatchResult({DateTime? receivedAt, List<CommandResult>? results}) = _BatchResult;

  factory BatchResult.fromJson(Map<String, Object?> json) => _$BatchResultFromJson(json);
}
