// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'resolve_review_request.freezed.dart';
part 'resolve_review_request.g.dart';

@Freezed()
abstract class ResolveReviewRequest with _$ResolveReviewRequest {
  const factory ResolveReviewRequest({
    String? note,
  }) = _ResolveReviewRequest;
  
  factory ResolveReviewRequest.fromJson(Map<String, Object?> json) => _$ResolveReviewRequestFromJson(json);
}
