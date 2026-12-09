// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'customer_add_alias_request.freezed.dart';
part 'customer_add_alias_request.g.dart';

@Freezed()
abstract class CustomerAddAliasRequest with _$CustomerAddAliasRequest {
  const factory CustomerAddAliasRequest({
    required String alias,
  }) = _CustomerAddAliasRequest;
  
  factory CustomerAddAliasRequest.fromJson(Map<String, Object?> json) => _$CustomerAddAliasRequestFromJson(json);
}
