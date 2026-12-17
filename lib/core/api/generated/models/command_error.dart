// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'command_error.freezed.dart';
part 'command_error.g.dart';

@Freezed()
abstract class CommandError with _$CommandError {
  const factory CommandError({String? code, String? message}) = _CommandError;

  factory CommandError.fromJson(Map<String, Object?> json) => _$CommandErrorFromJson(json);
}
