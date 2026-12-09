// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_alias_view.freezed.dart';
part 'product_alias_view.g.dart';

@Freezed()
abstract class ProductAliasView with _$ProductAliasView {
  const factory ProductAliasView({
    String? alias,
    DateTime? approvedAt,
    String? approvedByMembershipId,
    String? id,
  }) = _ProductAliasView;
  
  factory ProductAliasView.fromJson(Map<String, Object?> json) => _$ProductAliasViewFromJson(json);
}
