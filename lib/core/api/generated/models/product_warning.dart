// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_warning.freezed.dart';
part 'product_warning.g.dart';

/// Something worth a second look that did not stop the request, e.g. {@value ProductRules#BUYING_ABOVE_SELLING}.
@Freezed()
abstract class ProductWarning with _$ProductWarning {
  const factory ProductWarning({String? code, String? message}) = _ProductWarning;

  factory ProductWarning.fromJson(Map<String, Object?> json) => _$ProductWarningFromJson(json);
}
