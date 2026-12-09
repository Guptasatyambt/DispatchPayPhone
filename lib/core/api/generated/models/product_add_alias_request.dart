// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'product_add_alias_request.freezed.dart';
part 'product_add_alias_request.g.dart';

@Freezed()
abstract class ProductAddAliasRequest with _$ProductAddAliasRequest {
  const factory ProductAddAliasRequest({
    required String alias,
  }) = _ProductAddAliasRequest;
  
  factory ProductAddAliasRequest.fromJson(Map<String, Object?> json) => _$ProductAddAliasRequestFromJson(json);
}
