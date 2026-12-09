// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_mobile_request.freezed.dart';
part 'update_mobile_request.g.dart';

@Freezed()
abstract class UpdateMobileRequest with _$UpdateMobileRequest {
  const factory UpdateMobileRequest({
    required String mobile,
  }) = _UpdateMobileRequest;
  
  factory UpdateMobileRequest.fromJson(Map<String, Object?> json) => _$UpdateMobileRequestFromJson(json);
}
