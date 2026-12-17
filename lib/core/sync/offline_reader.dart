import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../errors/app_failure.dart';
import '../ui/paged_list.dart';
import 'connection_status.dart';
import 'offline_copy.dart';
import 'sync_controller.dart';
import 'sync_store.dart';

/// Reads from the server while it can be reached, and from the copy offline
/// sync keeps on the phone when it can't. Already offline: straight to the
/// phone, without waiting for a request to fail.
class OfflineReader {
  OfflineReader(this._store, this._online, {void Function()? onQueued}) : _onQueued = onQueued;

  final OfflineStore? Function() _store;
  final bool Function() _online;
  final void Function()? _onQueued;

  /// Where to queue an action instead of sending it: the phone's store while
  /// the app knows it is offline and has a downloaded copy to act on; null
  /// otherwise (the action is sent as usual). Only a known-offline action is
  /// queued, so nothing that may have reached the server is ever sent twice.
  Future<OfflineStore?> queueStore() async => _online() ? null : _usableStore();

  /// After queueing: counted and sent as soon as the app is back online.
  void queued() => _onQueued?.call();

  /// The phone's store, for writes queued offline.
  OfflineStore? get store => _store();

  bool get online => _online();

  /// The store, once it holds a complete download.
  Future<OfflineStore?> _usableStore() async {
    final store = _store();
    return store != null && await store.hasCopy() ? store : null;
  }

  /// [fetch] online; [local] (null when the phone has nothing) otherwise.
  Future<T> read<T>(Future<T> Function() fetch, Future<T?> Function(OfflineStore store) local) async {
    final store = await _usableStore();
    if (store != null && !_online()) {
      final kept = await local(store);
      if (kept != null) return kept;
      throw const AppFailure(kind: FailureKind.network);
    }
    try {
      return await fetch();
    } on Object catch (error) {
      if (store == null || !isUnreachable(error)) rethrow;
      final kept = await local(store);
      if (kept == null) rethrow;
      return kept;
    }
  }
}

final offlineReaderProvider = Provider<OfflineReader>(
  (ref) => OfflineReader(
    () => ref.read(offlineStoreProvider),
    () => ref.read(connectionStatusProvider),
    onQueued: () => unawaited(ref.read(syncControllerProvider.notifier).queued()),
  ),
);

/// Whether an action on [id] waits on this phone to be sent (or was refused):
/// what a screen says after saving — "saved on this phone", not "done".
Future<bool> isQueuedOffline(OfflineStore? store, String? id) async =>
    id != null && store != null && (await store.pendingIds()).contains(id);

/// Whether [query] (case ignored) is in any of [values]; a blank query matches all.
bool matchesQuery(String? query, Iterable<Object?> values) {
  final q = query?.trim().toLowerCase() ?? '';
  if (q.isEmpty) return true;
  return values.any((v) => v != null && '$v'.toLowerCase().contains(q));
}

/// The aliases of a cached product or customer (`aliases[].alias`).
Iterable<Object?> aliasesOf(Map<String, Object?> json) =>
    (json['aliases'] as List?)?.map((a) => a is Map ? a['alias'] : null) ?? const [];

/// The name of a nested `{id, name}` object such as `customer`.
Object? nameOf(Object? nested) => nested is Map ? nested['name'] : null;

/// Records from the phone as one complete page (the phone has them all).
PageChunk<T> localPage<T>(List<T> items) => PageChunk(items, next: null);

/// Sorts newest first by the ISO time in [field].
List<Map<String, Object?>> newestFirst(List<Map<String, Object?>> records, String field) =>
    records..sort((a, b) => '${b[field] ?? ''}'.compareTo('${a[field] ?? ''}'));

/// Sorts by name, case ignored.
List<Map<String, Object?>> byName(List<Map<String, Object?>> records) =>
    records..sort((a, b) => '${a['name'] ?? ''}'.toLowerCase().compareTo('${b['name'] ?? ''}'.toLowerCase()));
