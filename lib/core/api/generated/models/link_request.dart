// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'invoice_request.dart';

part 'link_request.freezed.dart';
part 'link_request.g.dart';

/// Exactly one of <code>invoiceId</code> and <code>invoice</code>.
@Freezed()
abstract class LinkRequest with _$LinkRequest {
  const factory LinkRequest({
    InvoiceRequest? invoice,
    String? invoiceId,
  }) = _LinkRequest;
  
  factory LinkRequest.fromJson(Map<String, Object?> json) => _$LinkRequestFromJson(json);
}
