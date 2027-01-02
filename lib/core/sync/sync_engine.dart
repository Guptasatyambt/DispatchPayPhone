import 'dart:convert';

import '../api/generated/clients/m12_offline_sync_client.dart';
import '../api/generated/models/command_result.dart';
import '../api/generated/models/command_result_status.dart';
import '../api/generated/models/sync_change.dart';
import '../api/generated/models/sync_change_op.dart';
import '../api/generated/models/sync_command.dart';
import '../api/generated/models/sync_commands_request.dart';
import '../db/app_database.dart';
import '../errors/app_failure.dart';
import '../time/clock.dart';
import 'sync_store.dart';

/// Moves data between the phone and the server for one user and business
/// (backend module M12). Download: a snapshot when there is no usable
/// cursor, then the change feed. Upload: queued actions in the order they
/// were done, at most [batchSize] at a time. The server stays authoritative:
/// a queued action counts as done only once its result says `ACCEPTED`.
class SyncEngine {
  SyncEngine(this._api, this._db, this.scope, this._clock);

  final M12OfflineSyncClient _api;
  final AppDatabase _db;
  final TenantScope scope;
  final Clock _clock;

  static const batchSize = 50;
  static const pageSize = 200;

  /// Types of the records a command result can replace (`resourceType`).
  static const _cachedResults = {SyncType.order, SyncType.dispatch, SyncType.returned};

  // ---- download ----

  /// Brings the phone's copy up to date. Starts (or resumes) a snapshot when
  /// there is no change cursor; starts over when the copy was made for an older
  /// app version, the server says the cursor is too old or the user's access
  /// changed.
  Future<void> pull() async {
    for (var attempt = 0; attempt < 3; attempt++) {
      try {
        final kept = await _db.syncCursor(scope);
        final outdated = kept != null && kept.copyVersion < AppDatabase.copyVersion;
        if (outdated || kept?.changesCursor == null) await _snapshot(resumeAt: outdated ? null : kept?.snapshotCursor);
        if (await _changes()) return;
      } on AppFailure catch (failure) {
        if (failure.code != ErrorCodes.resyncRequired) rethrow;
      }
      // Too old, or access changed: drop what was downloaded and start again.
      await _db.resetServerRecords(scope);
    }
  }

  Future<void> _snapshot({String? resumeAt}) async {
    var cursor = resumeAt;
    while (true) {
      final page = await _guard(() => _api.syncSnapshot(limit: pageSize, cursor: cursor));
      await _db.transaction(() async {
        // A fresh snapshot replaces whatever an earlier one left behind, once
        // the server has answered: until then the old copy stays usable.
        if (cursor == null) await _db.resetServerRecords(scope);
        for (final item in page.items ?? const <SyncChange>[]) {
          await _apply(item);
        }
        final done = page.done ?? false;
        await _db.saveSyncCursor(
          scope,
          changesCursor: done ? page.changesCursor : null,
          snapshotCursor: done ? null : page.nextCursor,
        );
      });
      if (page.done ?? false) return;
      cursor = page.nextCursor;
    }
  }

  /// Follows the change feed to its end. False when the user's access
  /// changed and the download must start over.
  Future<bool> _changes() async {
    var cursor = (await _db.syncCursor(scope))?.changesCursor;
    while (true) {
      final page = await _guard(() => _api.syncChanges(limit: pageSize, cursor: cursor));
      final changes = page.changes ?? const <SyncChange>[];
      if (changes.any((c) => c.op == SyncChangeOp.scopeChanged)) return false;
      await _db.transaction(() async {
        for (final change in changes) {
          await _apply(change);
        }
        // Always kept, even for an empty page: the cursor moves on regardless.
        await _db.saveSyncCursor(
          scope,
          changesCursor: page.nextCursor ?? cursor,
          snapshotCursor: null,
          lastSyncedAt: _clock(),
        );
      });
      cursor = page.nextCursor ?? cursor;
      if (!(page.hasMore ?? false)) return true;
    }
  }

  Future<void> _apply(SyncChange change) async {
    final type = change.type?.json;
    final id = change.id;
    if (type == null || id == null) return;
    switch (change.op) {
      case SyncChangeOp.upsert when change.data is Map:
        await _db.putServerRecord(scope, type, id, jsonEncode(change.data), _clock());
      case SyncChangeOp.delete:
        await _db.dropServerRecord(scope, type, id, _clock());
      default:
        break;
    }
  }

  /// Turns a 410 into [ErrorCodes.resyncRequired] whatever its code says.
  static Future<T> _guard<T>(Future<T> Function() call) async {
    try {
      return await call();
    } on Object catch (error) {
      final failure = AppFailure.from(error);
      if (failure.status == 410) {
        throw AppFailure(kind: failure.kind, code: ErrorCodes.resyncRequired, status: 410, cause: error);
      }
      throw failure;
    }
  }

  // ---- upload ----

  /// The commands to send now, oldest first: every pending one, except those
  /// about a record whose earlier command was refused (they wait for the
  /// user to deal with it).
  static List<QueuedCommand> sendable(List<QueuedCommand> queue) {
    final stuck = <String>{};
    final ready = <QueuedCommand>[];
    for (final c in queue) {
      final target = c.targetId;
      if (QueuedStatus.failed(c.status)) {
        if (target != null) stuck.add(target);
      } else if (target == null || !stuck.contains(target)) {
        ready.add(c);
      }
    }
    return ready;
  }

  /// Sends the queue, a batch at a time, and records each result. After a
  /// lost response the same commands go again: the server answers those it
  /// already applied with their stored result and applies nothing twice.
  /// Returns the commands the server accepted, with their results.
  Future<List<(QueuedCommand, CommandResult)>> push() async {
    final accepted = <(QueuedCommand, CommandResult)>[];
    while (true) {
      final batch = sendable(await _db.queuedCommands(scope)).take(batchSize).toList();
      if (batch.isEmpty) return accepted;
      final result = await _guard(
        () => _api.syncSubmit(
          body: SyncCommandsRequest(
            commands: [
              for (final c in batch)
                SyncCommand(
                  clientCommandId: c.clientCommandId,
                  type: c.type,
                  occurredAt: c.occurredAt.toUtc(),
                  expectedVersion: c.expectedVersion,
                  payload: jsonDecode(c.payloadJson),
                ),
            ],
          ),
        ),
      );
      final byId = {for (final r in result.results ?? const <CommandResult>[]) r.clientCommandId: r};
      var progressed = false;
      await _db.transaction(() async {
        for (final c in batch) {
          final r = byId[c.clientCommandId];
          if (r == null) continue;
          progressed = true;
          if (r.status == CommandResultStatus.accepted) {
            accepted.add((c, r));
            await _db.removeCommand(scope, c.clientCommandId);
            final type = r.resourceType ?? c.targetType;
            final id = r.resourceId ?? c.targetId;
            if (type != null && id != null && _cachedResults.contains(type) && r.result is Map) {
              await _db.putServerRecord(scope, type, id, jsonEncode(r.result), _clock());
            }
            // The local copy goes once nothing else about the record waits.
            final target = c.targetId;
            if (target != null && c.targetType != null) {
              final rest = await _db.queuedCommands(scope);
              if (!rest.any((o) => o.targetId == target)) {
                await _db.dropLocalRecord(scope, c.targetType!, target, _clock());
              }
            }
          } else {
            await _db.markCommand(
              scope,
              c.clientCommandId,
              status: r.status == CommandResultStatus.rejected ? QueuedStatus.rejected : QueuedStatus.conflict,
              errorCode: r.error?.code,
              errorMessage: r.error?.message,
            );
          }
        }
      });
      // A server that answered none of them: stop rather than loop.
      if (!progressed) return accepted;
    }
  }
}
