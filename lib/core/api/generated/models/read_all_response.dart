// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'read_all_response.freezed.dart';
part 'read_all_response.g.dart';

@Freezed()
abstract class ReadAllResponse with _$ReadAllResponse {
  const factory ReadAllResponse({int? marked}) = _ReadAllResponse;

  factory ReadAllResponse.fromJson(Map<String, Object?> json) => _$ReadAllResponseFromJson(json);
}
