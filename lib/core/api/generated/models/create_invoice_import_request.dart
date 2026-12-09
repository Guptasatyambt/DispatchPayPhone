// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'create_invoice_import_request.freezed.dart';
part 'create_invoice_import_request.g.dart';

@Freezed()
abstract class CreateInvoiceImportRequest with _$CreateInvoiceImportRequest {
  const factory CreateInvoiceImportRequest({
    required String fileName,

    /// exact size of the file that will be uploaded
    required int sizeBytes,
  }) = _CreateInvoiceImportRequest;
  
  factory CreateInvoiceImportRequest.fromJson(Map<String, Object?> json) => _$CreateInvoiceImportRequestFromJson(json);
}
