// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'batch_ref.freezed.dart';
part 'batch_ref.g.dart';

/// A batch as stock responses show it (its buying price is product data, see the batch list).
@Freezed()
abstract class BatchRef with _$BatchRef {
  const factory BatchRef({String? batchNumber, String? expiryDate, String? id, String? manufactureDate}) = _BatchRef;

  factory BatchRef.fromJson(Map<String, Object?> json) => _$BatchRefFromJson(json);
}
