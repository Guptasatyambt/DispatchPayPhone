import 'dart:async';
import 'dart:convert';

import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../features/voice/data/voice_repository.dart';
import '../api/api_client.dart';
import '../api/generated/models/command_result.dart';
import '../api/generated/models/voice_command_view.dart';
import '../auth/session_controller.dart';
import '../db/app_database.dart';
import '../errors/app_failure.dart';
import '../tenancy/selected_business.dart';
import '../time/clock.dart';
import 'connection_status.dart';
import 'sync_engine.dart';
import 'sync_store.dart';

/// Whether the app syncs by itself (on start, on reconnect, every few
/// minutes). Off in widget tests, which sync on demand.
final syncAutoStartProvider = Provider<bool>((ref) => true);

/// Where offline sync stands for the selected business.
@immutable
class SyncState {
  const SyncState({
    this.running = false,
    this.lastSyncedAt,
    this.pending = 0,
    this.failed = 0,
    this.downloaded = false,
    this.error,
  });

  final bool running;
  final DateTime? lastSyncedAt;

  /// Actions waiting to be sent.
  final int pending;

  /// Actions the server refused, waiting for the user.
  final int failed;

  /// A complete copy is on the phone (a snapshot finished at least once).
  final bool downloaded;

  /// Why the last sync stopped, if it did.
  final AppFailure? error;

  SyncState copyWith({
    bool? running,
    DateTime? lastSyncedAt,
    int? pending,
    int? failed,
    bool? downloaded,
    AppFailure? error,
    bool clearError = false,
  }) => SyncState(
    running: running ?? this.running,
    lastSyncedAt: lastSyncedAt ?? this.lastSyncedAt,
    pending: pending ?? this.pending,
    failed: failed ?? this.failed,
    downloaded: downloaded ?? this.downloaded,
    error: clearError ? null : error ?? this.error,
  );
}

/// Runs offline sync for the selected business, one run at a time, and
/// keeps the counts the app shows. Reloads for each user and business.
class SyncController extends Notifier<SyncState> {
  Future<void>? _running;

  TenantScope? get _scope => ref.read(tenantScopeProvider);

  SyncEngine? _engine() {
    final scope = _scope;
    if (scope == null) return null;
    return SyncEngine(
      ref.read(apiProvider).m12OfflineSync,
      ref.read(appDatabaseProvider),
      scope,
      ref.read(clockProvider),
    );
  }

  @override
  SyncState build() {
    // Watched directly (not through tenantScopeProvider), so a business
    // switch rebuilds this once instead of while a screen is building.
    final userId = ref.watch(sessionControllerProvider.select((s) => s.session?.userId));
    final businessId = ref.watch(selectedBusinessProvider);
    if (userId == null || businessId == null) return const SyncState();
    if (ref.watch(syncAutoStartProvider)) {
      // Back online: send what waits and catch up.
      ref.listen(connectionStatusProvider, (was, online) {
        if (online && was == false) unawaited(syncNow());
      });
    }
    unawaited(Future.microtask(refreshCounts));
    return const SyncState();
  }

  /// Re-reads the queue and cursor: after queueing or dealing with an action.
  Future<void> refreshCounts() async {
    final scope = _scope;
    if (scope == null) return;
    final db = ref.read(appDatabaseProvider);
    final queue = await db.queuedCommands(scope);
    final cursor = await db.syncCursor(scope);
    if (_scope != scope) return;
    state = state.copyWith(
      pending: queue.where((c) => !QueuedStatus.failed(c.status)).length,
      failed: queue.where((c) => QueuedStatus.failed(c.status)).length,
      downloaded: cursor?.changesCursor != null,
      lastSyncedAt: cursor?.lastSyncedAt,
    );
  }

  /// Sends the queue, then downloads what changed. A run already going is
  /// joined, not repeated.
  Future<void> syncNow() => _running ??= _run().whenComplete(() => _running = null);

  Future<void> _run() async {
    final engine = _engine();
    if (engine == null) return;
    state = state.copyWith(running: true, clearError: true);
    try {
      final accepted = await engine.push();
      if (_scope == engine.scope) await _remember(accepted);
      await engine.pull();
    } on Object catch (error) {
      if (_scope == engine.scope) state = state.copyWith(error: AppFailure.from(error));
    } finally {
      if (_scope == engine.scope) {
        state = state.copyWith(running: false);
        await refreshCounts();
      }
    }
  }

  /// A voice command typed offline and accepted now goes in the recent
  /// commands, like one sent online, so the user can clarify and confirm it.
  Future<void> _remember(List<(QueuedCommand, CommandResult)> accepted) async {
    for (final (command, result) in accepted) {
      final id = result.resourceId;
      if (command.type != SyncCommandType.voiceCommandSubmit || id == null) continue;
      final payload = jsonDecode(command.payloadJson) as Map<String, Object?>;
      final sent = result.result is Map ? jsonOf((result.result! as Map).cast<String, Object?>()) : null;
      final view = sent == null ? null : VoiceCommandView.fromJson(sent);
      await ref
          .read(voiceHistoryProvider.notifier)
          .add(
            VoiceCommandView(
              id: id,
              transcript: view?.transcript ?? payload['transcript'] as String?,
              createdAt: view?.createdAt ?? command.occurredAt,
            ),
          );
    }
  }

  /// After an action was queued: counted now, sent as soon as possible.
  Future<void> queued() async {
    await refreshCounts();
    if (ref.read(syncAutoStartProvider) && ref.read(connectionStatusProvider)) unawaited(syncNow());
  }

  /// Gives up a queued action. Giving up one that creates a record gives up
  /// every later action on that record too, and the record's local copy.
  Future<void> discard(QueuedCommand command) async {
    final scope = _scope;
    if (scope == null) return;
    final db = ref.read(appDatabaseProvider);
    await db.transaction(() async {
      final creates = _createTypes.contains(command.type);
      final queue = await db.queuedCommands(scope);
      for (final c in queue) {
        final same = c.clientCommandId == command.clientCommandId;
        final dependent = creates && c.seq > command.seq && c.targetId != null && c.targetId == command.targetId;
        if (same || dependent) await db.removeCommand(scope, c.clientCommandId);
      }
      final target = command.targetId;
      if (target != null && command.targetType != null) {
        final rest = await db.queuedCommands(scope);
        if (!rest.any((c) => c.targetId == target)) {
          await db.dropLocalRecord(scope, command.targetType!, target, ref.read(clockProvider)());
        }
      }
    });
    await refreshCounts();
  }

  /// Sends a refused action again under a new id, against the record as the
  /// server has it now (its latest version).
  Future<void> retry(QueuedCommand command) async {
    final scope = _scope;
    if (scope == null) return;
    final db = ref.read(appDatabaseProvider);
    int? version;
    if (command.expectedVersion != null && command.targetType != null && command.targetId != null) {
      final server = await ref.read(offlineStoreProvider)?.serverCopy(command.targetType!, command.targetId!);
      version = (server?['version'] as num?)?.toInt();
    }
    await db.requeueCommand(
      scope,
      command.clientCommandId,
      newClientCommandId: 'c-${newClientId()}',
      expectedVersion: version,
    );
    await refreshCounts();
    unawaited(syncNow());
  }

  /// Throws away the downloaded copy and downloads everything again.
  /// Unsent actions stay.
  Future<void> downloadAgain() async {
    final scope = _scope;
    if (scope == null) return;
    await ref.read(appDatabaseProvider).resetServerRecords(scope);
    await refreshCounts();
    await syncNow();
  }

  static const _createTypes = {
    SyncCommandType.orderDraftCreate,
    SyncCommandType.dispatchDraftCreate,
    SyncCommandType.returnRecord,
  };
}

final syncControllerProvider = NotifierProvider<SyncController, SyncState>(SyncController.new);

/// Keeps the app synced while it is open: on start, every few minutes and
/// whenever it comes back to the front. Sits once in the app shell.
class SyncHeartbeat extends ConsumerStatefulWidget {
  const SyncHeartbeat({super.key, required this.child});

  final Widget child;

  static const interval = Duration(minutes: 5);

  @override
  ConsumerState<SyncHeartbeat> createState() => _SyncHeartbeatState();
}

class _SyncHeartbeatState extends ConsumerState<SyncHeartbeat> {
  Timer? _timer;
  AppLifecycleListener? _lifecycle;

  void _sync() {
    if (ref.read(connectionStatusProvider)) unawaited(ref.read(syncControllerProvider.notifier).syncNow());
  }

  @override
  void initState() {
    super.initState();
    if (!ref.read(syncAutoStartProvider)) return;
    _lifecycle = AppLifecycleListener(onResume: _sync);
    // A new business or user: start their sync straight away.
    ref.listenManual(tenantScopeProvider, (was, now) {
      if (now != null && was != now) _sync();
    });
    _timer = Timer.periodic(SyncHeartbeat.interval, (_) => _sync());
    WidgetsBinding.instance.addPostFrameCallback((_) => _sync());
  }

  @override
  void dispose() {
    _timer?.cancel();
    _lifecycle?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) => widget.child;
}
