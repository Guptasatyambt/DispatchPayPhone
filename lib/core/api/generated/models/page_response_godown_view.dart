// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'godown_view.dart';

part 'page_response_godown_view.freezed.dart';
part 'page_response_godown_view.g.dart';

/// Stable page envelope; never serialize Spring Data's <code>Page</code> directly.
@Freezed()
abstract class PageResponseGodownView with _$PageResponseGodownView {
  const factory PageResponseGodownView({
    List<GodownView>? items,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
  }) = _PageResponseGodownView;
  
  factory PageResponseGodownView.fromJson(Map<String, Object?> json) => _$PageResponseGodownViewFromJson(json);
}
