// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'movement_batch.freezed.dart';
part 'movement_batch.g.dart';

/// The batch of a movement.
@Freezed()
abstract class MovementBatch with _$MovementBatch {
  const factory MovementBatch({String? batchNumber, String? id}) = _MovementBatch;

  factory MovementBatch.fromJson(Map<String, Object?> json) => _$MovementBatchFromJson(json);
}
