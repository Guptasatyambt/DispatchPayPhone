// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'failure.freezed.dart';
part 'failure.g.dart';

@Freezed()
abstract class Failure with _$Failure {
  const factory Failure({
    String? code,
    String? message,
  }) = _Failure;
  
  factory Failure.fromJson(Map<String, Object?> json) => _$FailureFromJson(json);
}
