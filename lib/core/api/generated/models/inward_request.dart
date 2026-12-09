// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'stock_line_request.dart';

part 'inward_request.freezed.dart';
part 'inward_request.g.dart';

@Freezed()
abstract class InwardRequest with _$InwardRequest {
  const factory InwardRequest({
    required String godownId,
    required List<StockLineRequest> lines,
    String? note,

    /// e.g. the supplier's bill number
    String? reference,

    /// <code>INWARD</code> (default) or <code>OPENING</code>: the first stock of a product in the.
    ///                   godown, refused once the pair has any movement.
    String? source,
  }) = _InwardRequest;
  
  factory InwardRequest.fromJson(Map<String, Object?> json) => _$InwardRequestFromJson(json);
}
