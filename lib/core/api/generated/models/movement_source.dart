// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'movement_source.freezed.dart';
part 'movement_source.g.dart';

/// What posted a movement: a stock document line, or an import row.
@Freezed()
abstract class MovementSource with _$MovementSource {
  const factory MovementSource({
    String? id,
    int? line,
    String? type,
  }) = _MovementSource;
  
  factory MovementSource.fromJson(Map<String, Object?> json) => _$MovementSourceFromJson(json);
}
