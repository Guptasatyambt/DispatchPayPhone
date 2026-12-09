// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'error_report.freezed.dart';
part 'error_report.g.dart';

@Freezed()
abstract class ErrorReport with _$ErrorReport {
  const factory ErrorReport({
    DateTime? expiresAt,
    String? fileName,
    String? url,
  }) = _ErrorReport;
  
  factory ErrorReport.fromJson(Map<String, Object?> json) => _$ErrorReportFromJson(json);
}
