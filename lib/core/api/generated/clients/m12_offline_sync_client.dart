// coverage:ignore-file
// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, unused_import, invalid_annotation_target, unnecessary_import

import 'package:dio/dio.dart';
import 'package:retrofit/retrofit.dart';

import '../models/batch_result.dart';
import '../models/changes_page.dart';
import '../models/snapshot_page.dart';
import '../models/sync_commands_request.dart';

part 'm12_offline_sync_client.g.dart';

@RestApi()
abstract class M12OfflineSyncClient {
  factory M12OfflineSyncClient(Dio dio, {String? baseUrl}) = _M12OfflineSyncClient;

  /// Returns the caller's changes after <code>cursor</code>, oldest first.
  ///
  /// Returns the caller's changes after <code>cursor</code>, oldest first. <code>410 RESYNC_REQUIRED</code> when.
  ///  the cursor is older than the kept changes: download a snapshot instead.
  @GET('/v1/sync/changes')
  Future<ChangesPage> syncChanges({@Query('limit') int? limit = 100, @Query('cursor') String? cursor});

  /// Applies queued commands in order, each on its own: <code>200</code> with an outcome per command.
  ///  (<code>ACCEPTED</code>, <code>REJECTED</code> or <code>CONFLICT</code>).
  ///
  /// Applies queued commands in order, each on its own: <code>200</code> with an outcome per command.
  ///  (<code>ACCEPTED</code>, <code>REJECTED</code> or <code>CONFLICT</code>). Sending the batch again applies nothing twice.
  @POST('/v1/sync/commands')
  Future<BatchResult> syncSubmit({@Body() required SyncCommandsRequest body});

  /// Returns a page of every record the caller may cache, pinned to the watermark of its first page;.
  ///  pass <code>nextCursor</code> back until <code>done</code>, then follow <code>changesCursor</code> on the changes feed.
  ///
  /// Returns a page of every record the caller may cache, pinned to the watermark of its first page;.
  ///  pass <code>nextCursor</code> back until <code>done</code>, then follow <code>changesCursor</code> on the changes feed.
  @GET('/v1/sync/snapshot')
  Future<SnapshotPage> syncSnapshot({@Query('limit') int? limit = 100, @Query('cursor') String? cursor});
}
