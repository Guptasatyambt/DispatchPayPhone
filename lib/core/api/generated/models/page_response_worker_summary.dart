// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'worker_summary.dart';

part 'page_response_worker_summary.freezed.dart';
part 'page_response_worker_summary.g.dart';

/// Stable page envelope; never serialize Spring Data's <code>Page</code> directly.
@Freezed()
abstract class PageResponseWorkerSummary with _$PageResponseWorkerSummary {
  const factory PageResponseWorkerSummary({
    List<WorkerSummary>? items,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
  }) = _PageResponseWorkerSummary;
  
  factory PageResponseWorkerSummary.fromJson(Map<String, Object?> json) => _$PageResponseWorkerSummaryFromJson(json);
}
