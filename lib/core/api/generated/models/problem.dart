// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'errors.dart';

part 'problem.freezed.dart';
part 'problem.g.dart';

/// RFC 9457 problem details with DispatchPay extensions
@Freezed()
abstract class Problem with _$Problem {
  const factory Problem({
    /// Stable machine-readable error code (ErrorCode)
    String? code,

    /// Echo of X-Correlation-Id
    String? correlationId,
    String? detail,

    /// Per-field validation failures (422 VALIDATION_FAILED only)
    List<Errors>? errors,
    String? instance,

    /// Newest published app build (426 APP_UPDATE_REQUIRED only)
    int? latestBuild,

    /// Oldest app build still served (426 APP_UPDATE_REQUIRED only)
    int? minSupportedBuild,
    int? status,

    /// Where to update the app, if configured (426 APP_UPDATE_REQUIRED only)
    String? storeUrl,
    DateTime? timestamp,
    String? title,
    String? type,
  }) = _Problem;

  factory Problem.fromJson(Map<String, Object?> json) => _$ProblemFromJson(json);
}
