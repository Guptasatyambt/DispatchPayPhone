import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/features/feature_registry.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/sync/sync_controller.dart';
import '../../../core/sync/sync_store.dart';
import '../../../core/ui/value_text.dart';

/// The records an offline action is about, and whether one of those actions
/// was refused. Read again whenever the queue changes.
final pendingRecordsProvider = FutureProvider.autoDispose<Map<String, bool>>((ref) async {
  // The counts change whenever an action is queued, sent or dealt with.
  ref.watch(syncControllerProvider.select((s) => (s.pending, s.failed, s.running)));
  final store = ref.watch(offlineStoreProvider);
  if (store == null) return const {};
  final pending = <String, bool>{};
  for (final c in await store.commands()) {
    final id = c.targetId;
    if (id != null) pending[id] = (pending[id] ?? false) || QueuedStatus.failed(c.status);
  }
  return pending;
});

/// After saving: when the action on [id] was queued on this phone instead of
/// sent, says so (it is not done yet) and returns true.
Future<bool> noticeIfQueued(WidgetRef ref, BuildContext context, String? id) async {
  final store = ref.read(offlineStoreProvider);
  if (id == null || store == null || !(await store.pendingIds()).contains(id)) return false;
  if (context.mounted) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(context.l10n.syncQueuedOffline)));
  }
  return true;
}

/// A record's list line, marked while an action on it waits on this phone.
class PendingSyncSubtitle extends ConsumerWidget {
  const PendingSyncSubtitle({super.key, required this.recordId, required this.text});

  final String? recordId;
  final String text;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final failed = recordId == null ? null : ref.watch(pendingRecordsProvider).value?[recordId];
    if (failed == null) return Text(text);
    final l10n = context.l10n;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(text),
        const SizedBox(height: 4),
        StatusChip(
          label: failed ? l10n.syncStatusRejected : l10n.syncPendingChip,
          tone: failed ? StatusTone.danger : StatusTone.warning,
        ),
      ],
    );
  }
}

/// The "Pending sync" chip of a record's row, shown only while an action
/// on it waits on this phone (or was refused).
class PendingSyncChip extends ConsumerWidget {
  const PendingSyncChip({super.key, required this.recordId});

  final String? recordId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final failed = recordId == null ? null : ref.watch(pendingRecordsProvider).value?[recordId];
    if (failed == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    return StatusChip(
      label: failed ? l10n.syncStatusRejected : l10n.syncPendingChip,
      tone: failed ? StatusTone.danger : StatusTone.warning,
    );
  }
}

/// On a record's page while an action on it waits on this phone: it is not
/// done until it syncs. Opens the sync screen.
class PendingSyncBanner extends ConsumerWidget {
  const PendingSyncBanner({super.key, required this.recordId});

  final String recordId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final failed = ref.watch(pendingRecordsProvider).value?[recordId];
    if (failed == null) return const SizedBox.shrink();
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Card(
      margin: const EdgeInsets.only(bottom: 8),
      color: failed ? theme.colorScheme.errorContainer : theme.colorScheme.secondaryContainer,
      child: ListTile(
        leading: Icon(failed ? Icons.sync_problem_outlined : Icons.cloud_upload_outlined),
        title: Text(failed ? l10n.syncFailedBanner : l10n.syncPendingBanner),
        trailing: TextButton(
          onPressed: () {
            Navigator.of(context, rootNavigator: true).popUntil((route) => route.isFirst);
            context.go(AppFeature.offlineSync.path);
          },
          child: Text(l10n.syncOpen),
        ),
      ),
    );
  }
}
