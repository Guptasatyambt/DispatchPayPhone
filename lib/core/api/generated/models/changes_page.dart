// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'sync_change.dart';

part 'changes_page.freezed.dart';
part 'changes_page.g.dart';

@Freezed()
abstract class ChangesPage with _$ChangesPage {
  const factory ChangesPage({
    List<SyncChange>? changes,

    /// more changes are already waiting: ask again right away
    bool? hasMore,

    /// pass back as <code>cursor</code>; it moves on even when nothing was returned
    String? nextCursor,
  }) = _ChangesPage;

  factory ChangesPage.fromJson(Map<String, Object?> json) => _$ChangesPageFromJson(json);
}
