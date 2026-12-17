// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:freezed_annotation/freezed_annotation.dart';

import 'sync_change.dart';

part 'snapshot_page.freezed.dart';
part 'snapshot_page.g.dart';

@Freezed()
abstract class SnapshotPage with _$SnapshotPage {
  const factory SnapshotPage({
    /// when done, the cursor of <code>GET /v1/sync/changes</code>: it picks up every.
    ///                       change since the snapshot started.
    String? changesCursor,
    bool? done,
    List<SyncChange>? items,

    /// pass back as <code>cursor</code> for the next page; <code>null</code> once done
    String? nextCursor,
  }) = _SnapshotPage;

  factory SnapshotPage.fromJson(Map<String, Object?> json) => _$SnapshotPageFromJson(json);
}
