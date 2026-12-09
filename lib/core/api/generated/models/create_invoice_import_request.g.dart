// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'create_invoice_import_request.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_CreateInvoiceImportRequest _$CreateInvoiceImportRequestFromJson(
  Map<String, dynamic> json,
) => _CreateInvoiceImportRequest(
  fileName: json['fileName'] as String,
  sizeBytes: (json['sizeBytes'] as num).toInt(),
);

Map<String, dynamic> _$CreateInvoiceImportRequestToJson(
  _CreateInvoiceImportRequest instance,
) => <String, dynamic>{
  'fileName': instance.fileName,
  'sizeBytes': instance.sizeBytes,
};
