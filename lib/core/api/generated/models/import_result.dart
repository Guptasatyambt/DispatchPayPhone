// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'import_result.freezed.dart';
part 'import_result.g.dart';

/// How the lines of one import landed.
@Freezed()
abstract class ImportResult with _$ImportResult {
  const factory ImportResult({int? credits, int? debits, int? linkedToCheques, int? needsReview}) = _ImportResult;

  factory ImportResult.fromJson(Map<String, Object?> json) => _$ImportResultFromJson(json);
}
