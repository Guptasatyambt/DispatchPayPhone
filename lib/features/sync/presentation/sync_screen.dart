import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/decimal_wire.dart';
import '../../../core/api/generated/models/product_summary.dart';
import '../../../core/api/generated/models/stock_line_request.dart';
import '../../../core/db/app_database.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/quantity.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/sync/connection_status.dart';
import '../../../core/sync/sync_controller.dart';
import '../../../core/sync/sync_engine.dart';
import '../../../core/sync/sync_store.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../stock/data/stock_repository.dart';
import '../../stock/presentation/stock_document_screen.dart';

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
    final store = ref.read(offlineStoreProvider);
    final inward = c.type == SyncCommandType.stockInward && store != null ? await QueuedInward.read(store, c) : null;
    if (!mounted) return;
    final canReceive = ref.read(businessAccessProvider).value?.has('STOCK_INWARD') ?? false;
    final action = await showModalBottomSheet<String>(
      context: context,
      useRootNavigator: true, // above the floating voice button
      isScrollControlled: true,
      useSafeArea: true,
      builder: (context) => SafeArea(
        child: ListView(
          shrinkWrap: true,
          children: [
            ListTile(
              title: Text(syncCommandLabel(l10n, c.type)),
              subtitle: Text([syncErrorText(l10n, c), ?c.errorMessage].join('\n')),
            ),
            if (inward != null) _InwardContents(inward: inward),
            if (inward != null && canReceive)
              ListTile(
                leading: const Icon(Icons.edit_outlined),
                title: Text(l10n.syncCorrect),
                subtitle: Text(l10n.syncCorrectHelp),
                onTap: () => Navigator.of(context).pop('correct'),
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
    if (!mounted) return;
    final controller = ref.read(syncControllerProvider.notifier);
    switch (action) {
      case 'correct':
        await pushPage<bool>(
          context,
          StockDocumentScreen.correct(inward!, problem: c.errorMessage ?? syncErrorText(l10n, c)),
        );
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
        padding: designListPadding,
        children: [
          if (widget.embedded) ...[
            ListPageHeader(title: l10n.featureOfflineSync, showPeriod: false),
            const SizedBox(height: 16),
          ] else
            const SizedBox(height: 8),
          HeroCard(
            accent: online ? BrandAccent.green : BrandAccent.red,
            icon: online ? Icons.cloud_done_outlined : Icons.cloud_off_outlined,
            solidBadge: true,
            title: online ? l10n.syncOnline : l10n.syncOffline,
            meta: !sync.downloaded
                ? l10n.syncNotDownloaded
                : last == null
                ? l10n.syncDownloaded
                : l10n.syncLastSynced(DateFormat.yMMMd(locale).add_jm().format(last.toLocal())),
            footer: sync.running || sync.error != null
                ? sync.running
                      ? const LinearProgressIndicator()
                      : Text(failureMessage(l10n, sync.error!), style: TextStyle(color: theme.colorScheme.error))
                : null,
          ),
          const SizedBox(height: 16),
          TwoColumnGrid(
            children: [
              CountCard(
                accent: BrandAccent.blue,
                icon: Icons.schedule_send_outlined,
                title: l10n.syncCardWaiting,
                count: sync.pending,
              ),
              CountCard(
                accent: sync.failed > 0 ? BrandAccent.red : BrandAccent.navy,
                icon: Icons.sync_problem_outlined,
                title: l10n.syncCardFailed,
                count: sync.failed,
              ),
            ],
          ),
          const SizedBox(height: 16),
          Row(
            children: [
              Expanded(
                child: OutlinedButton(
                  onPressed: online && !sync.running ? _downloadAgain : null,
                  child: Text(l10n.syncDownloadAgain),
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: FilledButton.icon(
                  onPressed: online && !sync.running ? _syncNow : null,
                  icon: const Icon(Icons.sync),
                  label: Text(l10n.syncNow),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(l10n.syncHelp, style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant)),
          const SizedBox(height: 20),
          DashboardSectionTitle(l10n.syncQueue),
          const SizedBox(height: 8),
          if (_queue != null && queue.isEmpty)
            Text(
              l10n.syncQueueEmpty,
              style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.onSurfaceVariant),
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
    return DesignScaffold(title: widget.embedded ? null : l10n.featureOfflineSync, body: body);
  }
}

/// What a refused inward was to receive.
class _InwardContents extends StatelessWidget {
  const _InwardContents({required this.inward});

  final QueuedInward inward;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final body = inward.body;
    String line(StockLineRequest line, ProductSummary product) {
      final quantity = line.quantity.toDecimalOrNull();
      final unit = line.unit ?? product.baseUnit ?? '';
      return l10n.stockReviewLine(
        quantity == null ? line.quantity : Quantity.formatWithUnit(quantity, unit, locale: locale),
        [
          product.name ?? product.sku ?? l10n.stockProductUnknown,
          if (line.batchNumber case final number?) l10n.stockBatchShown(number),
          if (LocalDate.tryParse(line.expiryDate) case final expiry?) l10n.batchExpiresOn(expiry.format(locale)),
        ].join(' · '),
      );
    }

    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (inward.command.label.isNotEmpty) Text(l10n.stockReviewGodown(inward.command.label)),
          if (body.reference case final reference?) Text('${l10n.stockReference}: $reference'),
          for (final (i, l) in body.lines.indexed)
            Padding(padding: const EdgeInsets.only(top: 4), child: Text(line(l, inward.products[i]))),
          if (body.note case final note?) Padding(padding: const EdgeInsets.only(top: 4), child: Text(note)),
        ],
      ),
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
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final failed = QueuedStatus.failed(command.status);
    final (label, tone) = switch (command.status) {
      QueuedStatus.rejected => (l10n.syncStatusRejected, StatusTone.danger),
      QueuedStatus.conflict => (l10n.syncStatusConflict, StatusTone.warning),
      _ when heldBack => (l10n.syncStatusHeld, StatusTone.neutral),
      _ => (l10n.syncStatusPending, StatusTone.info),
    };
    return DashboardRow(
      onTap: onTap,
      icon: failed ? Icons.sync_problem_outlined : Icons.schedule_send_outlined,
      accent: toneAccent(tone),
      title: syncCommandLabel(l10n, command.type),
      subtitle: [
        if (command.label.isNotEmpty) command.label,
        DateFormat.yMMMd(locale).add_jm().format(command.occurredAt.toLocal()),
      ].join(' · '),
      badge: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (failed)
            Padding(
              padding: const EdgeInsets.only(bottom: 4),
              child: Text(
                syncErrorText(l10n, command),
                style: theme.textTheme.bodySmall?.copyWith(color: theme.colorScheme.error),
              ),
            ),
          StatusChip(label: label, tone: tone),
        ],
      ),
      trailing: failed ? const Icon(Icons.chevron_right) : null,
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
