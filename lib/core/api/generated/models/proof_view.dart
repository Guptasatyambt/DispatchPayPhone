// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'payment_proof_upload.dart';
import 'proof_view_status.dart';

part 'proof_view.freezed.dart';
part 'proof_view.g.dart';

@Freezed()
abstract class ProofView with _$ProofView {
  const factory ProofView({
    String? claimId,
    DateTime? completedAt,
    String? contentType,
    DateTime? createdAt,
    String? fileName,
    String? id,
    String? rejectionReason,
    String? sha256,
    int? sizeBytes,
    ProofViewStatus? status,

    /// where to send the file; only when the proof was just created
    PaymentProofUpload? upload,
    String? uploadedByMembershipId,
    int? version,
  }) = _ProofView;

  factory ProofView.fromJson(Map<String, Object?> json) => _$ProofViewFromJson(json);
}
