// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'update_godown_request.freezed.dart';
part 'update_godown_request.g.dart';

@Freezed()
abstract class UpdateGodownRequest with _$UpdateGodownRequest {
  const factory UpdateGodownRequest({
    required String name,

    /// the godown's version as last read
    required int version,
  }) = _UpdateGodownRequest;
  
  factory UpdateGodownRequest.fromJson(Map<String, Object?> json) => _$UpdateGodownRequestFromJson(json);
}
