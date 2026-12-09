// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'row_view.dart';

part 'page_response_row_view.freezed.dart';
part 'page_response_row_view.g.dart';

/// Stable page envelope; never serialize Spring Data's <code>Page</code> directly.
@Freezed()
abstract class PageResponseRowView with _$PageResponseRowView {
  const factory PageResponseRowView({
    List<RowView>? items,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
  }) = _PageResponseRowView;
  
  factory PageResponseRowView.fromJson(Map<String, Object?> json) => _$PageResponseRowViewFromJson(json);
}
