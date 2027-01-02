// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'document_line_view.dart';
import 'stock_document_view_reason.dart';
import 'stock_document_view_type.dart';
import 'stock_warning.dart';

part 'stock_document_view.freezed.dart';
part 'stock_document_view.g.dart';

@Freezed()
abstract class StockDocumentView with _$StockDocumentView {
  const factory StockDocumentView({
    String? createdByMembershipId,
    String? godownId,
    String? id,
    List<DocumentLineView>? lines,
    String? note,
    DateTime? postedAt,
    StockDocumentViewReason? reason,
    String? reference,
    StockDocumentViewType? type,

    /// e.g. a batch bought above the selling price; shown only to cost readers
    List<StockWarning>? warnings,
  }) = _StockDocumentView;

  factory StockDocumentView.fromJson(Map<String, Object?> json) => _$StockDocumentViewFromJson(json);
}
