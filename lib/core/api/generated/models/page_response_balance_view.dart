// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'balance_view.dart';

part 'page_response_balance_view.freezed.dart';
part 'page_response_balance_view.g.dart';

/// Stable page envelope; never serialize Spring Data's <code>Page</code> directly.
@Freezed()
abstract class PageResponseBalanceView with _$PageResponseBalanceView {
  const factory PageResponseBalanceView({
    List<BalanceView>? items,
    int? page,
    int? size,
    int? totalElements,
    int? totalPages,
  }) = _PageResponseBalanceView;
  
  factory PageResponseBalanceView.fromJson(Map<String, Object?> json) => _$PageResponseBalanceViewFromJson(json);
}
