// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'proof_download.freezed.dart';
part 'proof_download.g.dart';

@Freezed()
abstract class ProofDownload with _$ProofDownload {
  const factory ProofDownload({DateTime? expiresAt, String? fileName, String? url}) = _ProofDownload;

  factory ProofDownload.fromJson(Map<String, Object?> json) => _$ProofDownloadFromJson(json);
}
