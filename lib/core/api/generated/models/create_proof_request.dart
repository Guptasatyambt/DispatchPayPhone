// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_proof_request.freezed.dart';
part 'create_proof_request.g.dart';

@Freezed()
abstract class CreateProofRequest with _$CreateProofRequest {
  const factory CreateProofRequest({
    String? claimId,

    /// one of image/jpeg, image/png, application/pdf
    String? contentType,
    String? fileName,

    /// the exact size of the file to be uploaded
    int? sizeBytes,
  }) = _CreateProofRequest;

  factory CreateProofRequest.fromJson(Map<String, Object?> json) => _$CreateProofRequestFromJson(json);
}
