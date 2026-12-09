// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'decision_request.freezed.dart';
part 'decision_request.g.dart';

@Freezed()
abstract class DecisionRequest with _$DecisionRequest {
  const factory DecisionRequest({
    String? note,
  }) = _DecisionRequest;
  
  factory DecisionRequest.fromJson(Map<String, Object?> json) => _$DecisionRequestFromJson(json);
}
