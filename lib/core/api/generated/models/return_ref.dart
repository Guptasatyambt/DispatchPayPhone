// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'return_ref_status.dart';

part 'return_ref.freezed.dart';
part 'return_ref.g.dart';

@Freezed()
abstract class ReturnRef with _$ReturnRef {
  const factory ReturnRef({
    String? id,
    String? number,
    DateTime? receivedAt,
    ReturnRefStatus? status,
  }) = _ReturnRef;
  
  factory ReturnRef.fromJson(Map<String, Object?> json) => _$ReturnRefFromJson(json);
}
