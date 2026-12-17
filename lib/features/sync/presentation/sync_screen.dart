import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/db/app_database.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/sync/connection_status.dart';
import '../../../core/sync/sync_controller.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/sync/sync_store.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';

/// What a queued action does, in words.
String syncCommandLabel(AppLocalizations l10n, String type) => switch (type) {
  SyncCommandType.orderDraftCreate => l10n.syncCmdOrderCreate,
  SyncCommandType.orderDraftUpdate => l10n.syncCmdOrderUpdate,
  SyncCommandType.dispatchDraftCreate => l10n.syncCmdDispatchCreate,
  SyncCommandType.dispatchConfirm => l10n.syncCmdDispatchConfirm,
  SyncCommandType.stockInward => l10n.syncCmdStockInward,
  SyncCommandType.returnRecord => l10n.syncCmdReturnRecord,
  SyncCommandType.returnInspect => l10n.syncCmdReturnInspect,
  SyncCommandType.voiceCommandSubmit => l10n.syncCmdVoice,
  _ => type,
};

/// Why the server did not accept a queued action.
String syncErrorText(AppLocalizations l10n, QueuedCommand c) => c.errorCode == ErrorCodes.dependencyFailed
    ? l10n.syncDependencyFailed
    : failureMessage(
        l10n,
        AppFailure(
          kind: c.status == QueuedStatus.rejected ? FailureKind.validation : FailureKind.conflict,
          code: c.errorCode,
        ),
      );

/// Offline sync: whether the phone is online, when it last caught up, the
/// actions waiting to be sent and those the server did not accept.
class SyncScreen extends ConsumerStatefulWidget {
  const SyncScreen({super.key, this.embedded = false});

  final bool embedded;

  @override
  ConsumerState<SyncScreen> createState() => _SyncScreenState();
}

class _SyncScreenState extends ConsumerState<SyncScreen> {
  List<QueuedCommand>? _queue;

  @override
  void initState() {
    super.initState();
    _reload();
  }

  Future<void> _reload() async {
    final queue = await ref.read(offlineStoreProvider)?.commands();
    if (mounted) setState(() => _queue = queue ?? const []);
  }

  Future<void> _syncNow() async {
    await ref.read(syncControllerProvider.notifier).syncNow();
    await _reload();
  }

  Future<void> _downloadAgain() async {
    final l10n = context.l10n;
    final sure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.syncDownloadAgain),
        content: Text(l10n.syncDownloadAgainBody),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.syncDownloadAgain)),
        ],
      ),
    );
    if (sure != true) return;
    await ref.read(syncControllerProvider.notifier).downloadAgain();
    await _reload();
  }

  Future<void> _deal(QueuedCommand c) async {
    final l10n = context.l10n;
    final action = await showModalBottomSheet<String>(
      context: context,
      isScrollControlled: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(syncCommandLabel(l10n, c.type)),
              subtitle: Text([syncErrorText(l10n, c), ?c.errorMessage].join('\n')),
            ),
            if (c.status == QueuedStatus.conflict)
              ListTile(
                leading: const Icon(Icons.replay),
                title: Text(l10n.syncRetry),
                subtitle: Text(l10n.syncRetryHelp),
                onTap: () => Navigator.of(context).pop('retry'),
              ),
            ListTile(
              leading: const Icon(Icons.delete_outline),
              title: Text(l10n.syncDiscard),
              subtitle: Text(l10n.syncDiscardHelp),
              onTap: () => Navigator.of(context).pop('discard'),
            ),
          ],
        ),
      ),
    );
    final controller = ref.read(syncControllerProvider.notifier);
    switch (action) {
      case 'retry':
        await controller.retry(c);
      case 'discard':
        await controller.discard(c);
      default:
        return;
    }
    await _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final online = ref.watch(connectionStatusProvider);
    final sync = ref.watch(syncControllerProvider);
    // Counts change when a sync ends or an action is queued elsewhere.
    ref.listen(syncControllerProvider, (was, now) {
      if (was?.running != now.running || was?.pending != now.pending || was?.failed != now.failed) _reload();
    });
    final queue = _queue ?? const <QueuedCommand>[];
    final sendable = {for (final c in SyncEngine.sendable(queue)) c.clientCommandId};
    final last = sync.lastSyncedAt;
    final body = RefreshIndicator(
      onRefresh: _syncNow,
      child: ListView(
        padding: const EdgeInsets.only(bottom: 32),
        children: [
          ListTile(
            leading: Icon(online ? Icons.cloud_done_outlined : Icons.cloud_off_outlined),
            title: Text(online ? l10n.syncOnline : l10n.syncOffline),
            subtitle: Text(
              !sync.downloaded
                  ? l10n.syncNotDownloaded
                  : last == null
                  ? l10n.syncDownloaded
                  : l10n.syncLastSynced(DateFormat.yMMMd(locale).add_jm().format(last.toLocal())),
            ),
          ),
          if (sync.running) const LinearProgressIndicator(),
          if (sync.error != null && !sync.running)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
              child: Text(failureMessage(l10n, sync.error!), style: TextStyle(color: theme.colorScheme.error)),
            ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                FilledButton.icon(
                  onPressed: online && !sync.running ? _syncNow : null,
                  icon: const Icon(Icons.sync),
                  label: Text(l10n.syncNow),
                ),
                OutlinedButton(
                  onPressed: online && !sync.running ? _downloadAgain : null,
                  child: Text(l10n.syncDownloadAgain),
                ),
              ],
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 0),
            child: Text(l10n.syncHelp, style: theme.textTheme.bodySmall),
          ),
          SectionHeader(l10n.syncQueue),
          if (_queue != null && queue.isEmpty)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
              child: Text(l10n.syncQueueEmpty, style: theme.textTheme.bodySmall),
            ),
          for (final c in queue)
            _QueuedTile(
              command: c,
              heldBack: !QueuedStatus.failed(c.status) && !sendable.contains(c.clientCommandId),
              onTap: QueuedStatus.failed(c.status) ? () => _deal(c) : null,
            ),
        ],
      ),
    );
    if (widget.embedded) return body;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.featureOfflineSync)),
      body: body,
    );
  }
}

class _QueuedTile extends StatelessWidget {
  const _QueuedTile({required this.command, required this.heldBack, this.onTap});

  final QueuedCommand command;
  final bool heldBack;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final failed = QueuedStatus.failed(command.status);
    final (label, tone) = switch (command.status) {
      QueuedStatus.rejected => (l10n.syncStatusRejected, StatusTone.danger),
      QueuedStatus.conflict => (l10n.syncStatusConflict, StatusTone.warning),
      _ when heldBack => (l10n.syncStatusHeld, StatusTone.neutral),
      _ => (l10n.syncStatusPending, StatusTone.info),
    };
    return ListTile(
      onTap: onTap,
      title: Text(syncCommandLabel(l10n, command.type)),
      subtitle: Text(
        [
          [
            if (command.label.isNotEmpty) command.label,
            DateFormat.yMMMd(locale).add_jm().format(command.occurredAt.toLocal()),
          ].join(' · '),
          if (failed) syncErrorText(l10n, command),
        ].join('\n'),
      ),
      isThreeLine: failed,
      trailing: StatusChip(label: label, tone: tone),
    );
  }
}

/// A strip above every screen while the phone is offline or actions wait:
/// what the user sees is the copy saved on the phone, and what they did
/// offline is not done yet. Opens the sync screen.
class SyncBanner extends ConsumerWidget {
  const SyncBanner({super.key, required this.onOpen});

  final VoidCallback onOpen;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final online = ref.watch(connectionStatusProvider);
    final sync = ref.watch(syncControllerProvider);
    final text = [
      if (!online) l10n.syncBannerOffline,
      if (sync.pending > 0) l10n.syncBannerPending(sync.pending),
      if (sync.failed > 0) l10n.syncBannerFailed(sync.failed),
    ];
    if (text.isEmpty) return const SizedBox.shrink();
    final warn = !online || sync.failed > 0;
    return Material(
      color: warn ? theme.colorScheme.errorContainer : theme.colorScheme.secondaryContainer,
      child: InkWell(
        onTap: onOpen,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          child: Row(
            children: [
              Icon(online ? Icons.sync_problem_outlined : Icons.cloud_off_outlined, size: 18),
              const SizedBox(width: 12),
              Expanded(child: Text(text.join(' '), style: theme.textTheme.bodySmall)),
              const Icon(Icons.chevron_right, size: 18),
            ],
          ),
        ),
      ),
    );
  }
}
