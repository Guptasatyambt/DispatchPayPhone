// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_business_request.freezed.dart';
part 'create_business_request.g.dart';

@Freezed()
abstract class CreateBusinessRequest with _$CreateBusinessRequest {
  const factory CreateBusinessRequest({
    required String name,
    String? timezone,
    bool? timezoneKnown,
  }) = _CreateBusinessRequest;
  
  factory CreateBusinessRequest.fromJson(Map<String, Object?> json) => _$CreateBusinessRequestFromJson(json);
}
