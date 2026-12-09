// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_godown_request.freezed.dart';
part 'create_godown_request.g.dart';

@Freezed()
abstract class CreateGodownRequest with _$CreateGodownRequest {
  const factory CreateGodownRequest({
    required String name,
  }) = _CreateGodownRequest;
  
  factory CreateGodownRequest.fromJson(Map<String, Object?> json) => _$CreateGodownRequestFromJson(json);
}
