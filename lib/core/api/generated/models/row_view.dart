// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'row_error.dart';

part 'row_view.freezed.dart';
part 'row_view.g.dart';

@Freezed()
abstract class RowView with _$RowView {
  const factory RowView({
    List<RowError>? errors,

    /// the record a committed row created
    String? resourceId,
    int? rowNumber,
    Map<String, String>? values,
  }) = _RowView;
  
  factory RowView.fromJson(Map<String, Object?> json) => _$RowViewFromJson(json);
}
