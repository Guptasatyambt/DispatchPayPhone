// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

part 'godown_scope.freezed.dart';
part 'godown_scope.g.dart';

/// Godowns the membership may act in. <code>all</code> for the owner; workers are limited to the listed ids.
@Freezed()
abstract class GodownScope with _$GodownScope {
  const factory GodownScope({
    bool? all,
    List<String>? godownIds,
  }) = _GodownScope;
  
  factory GodownScope.fromJson(Map<String, Object?> json) => _$GodownScopeFromJson(json);
}
