// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'sync_command.dart';

part 'sync_commands_request.freezed.dart';
part 'sync_commands_request.g.dart';

@Freezed()
abstract class SyncCommandsRequest with _$SyncCommandsRequest {
  const factory SyncCommandsRequest({required List<SyncCommand> commands}) = _SyncCommandsRequest;

  factory SyncCommandsRequest.fromJson(Map<String, Object?> json) => _$SyncCommandsRequestFromJson(json);
}
