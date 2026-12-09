// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'dispatch_confirm_request.freezed.dart';
part 'dispatch_confirm_request.g.dart';

@Freezed()
abstract class DispatchConfirmRequest with _$DispatchConfirmRequest {
  const factory DispatchConfirmRequest({
    required int version,
  }) = _DispatchConfirmRequest;
  
  factory DispatchConfirmRequest.fromJson(Map<String, Object?> json) => _$DispatchConfirmRequestFromJson(json);
}
