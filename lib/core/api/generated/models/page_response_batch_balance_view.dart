// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'batch_balance_view.dart';

part 'page_response_batch_balance_view.freezed.dart';
part 'page_response_batch_balance_view.g.dart';

/// Stable page envelope; never serialize Spring Data's <code>Page</code> directly.
@Freezed()
abstract class PageResponseBatchBalanceView with _$PageResponseBatchBalanceView {
  const factory PageResponseBatchBalanceView({
    List<BatchBalanceView>? items,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
  }) = _PageResponseBatchBalanceView;

  factory PageResponseBatchBalanceView.fromJson(Map<String, Object?> json) =>
      _$PageResponseBatchBalanceViewFromJson(json);
}
