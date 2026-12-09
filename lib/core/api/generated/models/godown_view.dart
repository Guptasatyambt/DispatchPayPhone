// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'godown_view.freezed.dart';
part 'godown_view.g.dart';

@Freezed()
abstract class GodownView with _$GodownView {
  const factory GodownView({
    DateTime? createdAt,
    String? id,
    String? name,
    DateTime? updatedAt,
    int? version,
  }) = _GodownView;
  
  factory GodownView.fromJson(Map<String, Object?> json) => _$GodownViewFromJson(json);
}
