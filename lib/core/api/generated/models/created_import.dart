// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'created_import_status.dart';
import 'created_import_type.dart';
import 'upload.dart';

part 'created_import.freezed.dart';
part 'created_import.g.dart';

@Freezed()
abstract class CreatedImport with _$CreatedImport {
  const factory CreatedImport({
    DateTime? createdAt,
    String? fileName,
    String? id,
    int? sizeBytes,
    CreatedImportStatus? status,
    CreatedImportType? type,
    Upload? upload,
  }) = _CreatedImport;
  
  factory CreatedImport.fromJson(Map<String, Object?> json) => _$CreatedImportFromJson(json);
}
