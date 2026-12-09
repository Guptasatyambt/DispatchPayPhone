// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'worker_summary.freezed.dart';
part 'worker_summary.g.dart';

@Freezed()
abstract class WorkerSummary with _$WorkerSummary {
  const factory WorkerSummary({
    String? email,
    DateTime? joinedAt,
    String? membershipId,

    /// the worker's profile mobile (E.164), as they entered it; not verified
    String? mobile,
    String? status,
  }) = _WorkerSummary;
  
  factory WorkerSummary.fromJson(Map<String, Object?> json) => _$WorkerSummaryFromJson(json);
}
