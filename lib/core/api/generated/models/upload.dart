// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'upload.freezed.dart';
part 'upload.g.dart';

/// The pre-signed upload: send the file with <code>method</code> to <code>url</code> with exactly these headers.
@Freezed()
abstract class Upload with _$Upload {
  const factory Upload({
    DateTime? expiresAt,
    Map<String, String>? headers,
    String? method,
    String? url,
  }) = _Upload;
  
  factory Upload.fromJson(Map<String, Object?> json) => _$UploadFromJson(json);
}
