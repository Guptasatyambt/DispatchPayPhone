// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'stock_warning.freezed.dart';
part 'stock_warning.g.dart';

/// Something worth a second look that did not stop the posting; <code>line</code> is 1-based.
@Freezed()
abstract class StockWarning with _$StockWarning {
  const factory StockWarning({String? code, int? line, String? message}) = _StockWarning;

  factory StockWarning.fromJson(Map<String, Object?> json) => _$StockWarningFromJson(json);
}
