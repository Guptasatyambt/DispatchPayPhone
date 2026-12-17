// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'export_create_request.freezed.dart';
part 'export_create_request.g.dart';

@Freezed()
abstract class ExportCreateRequest with _$ExportCreateRequest {
  const factory ExportCreateRequest({
    String? asOf,

    /// <code>SUMMARY</code>, <code>AGING</code> or <code>UNMATCHED</code>
    String? report,
  }) = _ExportCreateRequest;

  factory ExportCreateRequest.fromJson(Map<String, Object?> json) => _$ExportCreateRequestFromJson(json);
}
