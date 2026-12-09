// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'failure.dart';
import 'import_view_status.dart';
import 'import_view_type.dart';
import 'page_response_row_view.dart';

part 'import_view.freezed.dart';
part 'import_view.g.dart';

@Freezed()
abstract class ImportView with _$ImportView {
  const factory ImportView({
    /// the file's columns in file order, once validated
    List<String>? columns,

    /// whether <code>POST /commit</code> would be accepted now
    bool? commitAvailable,
    DateTime? committedAt,
    String? committedByMembershipId,
    DateTime? createdAt,
    String? createdByMembershipId,
    int? errorRows,
    Failure? failure,
    String? fileName,
    String? id,

    /// staged rows, only on <code>GET /imports/{id</code>}
    PageResponseRowView? rows,
    int? sizeBytes,
    ImportViewStatus? status,
    int? totalRows,
    ImportViewType? type,
    DateTime? updatedAt,
    DateTime? validatedAt,
    String? validatedByMembershipId,
  }) = _ImportView;
  
  factory ImportView.fromJson(Map<String, Object?> json) => _$ImportViewFromJson(json);
}
