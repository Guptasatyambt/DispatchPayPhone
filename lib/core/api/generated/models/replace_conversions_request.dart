// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'conversion_request.dart';

part 'replace_conversions_request.freezed.dart';
part 'replace_conversions_request.g.dart';

@Freezed()
abstract class ReplaceConversionsRequest with _$ReplaceConversionsRequest {
  const factory ReplaceConversionsRequest({
    required List<ConversionRequest> conversions,
    required int version,
  }) = _ReplaceConversionsRequest;
  
  factory ReplaceConversionsRequest.fromJson(Map<String, Object?> json) => _$ReplaceConversionsRequestFromJson(json);
}
