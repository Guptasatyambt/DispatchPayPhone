// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'export_view_report.dart';
import 'export_view_status.dart';

part 'export_view.freezed.dart';
part 'export_view.g.dart';

@Freezed()
abstract class ExportView with _$ExportView {
  const factory ExportView({
    String? asOf,
    DateTime? createdAt,

    /// a short-lived link while READY; <code>null</code> otherwise
    String? downloadUrl,
    DateTime? downloadUrlExpiresAt,
    String? errorCode,
    String? errorMessage,
    DateTime? expiresAt,
    String? fileName,
    DateTime? finishedAt,
    String? id,
    ExportViewReport? report,
    String? requestedByMembershipId,
    int? rowCount,
    ExportViewStatus? status,
  }) = _ExportView;

  factory ExportView.fromJson(Map<String, Object?> json) => _$ExportViewFromJson(json);
}
