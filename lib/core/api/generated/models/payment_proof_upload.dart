// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'payment_proof_upload.freezed.dart';
part 'payment_proof_upload.g.dart';

@Freezed()
abstract class PaymentProofUpload with _$PaymentProofUpload {
  const factory PaymentProofUpload({DateTime? expiresAt, Map<String, String>? headers, String? method, String? url}) =
      _PaymentProofUpload;

  factory PaymentProofUpload.fromJson(Map<String, Object?> json) => _$PaymentProofUploadFromJson(json);
}
