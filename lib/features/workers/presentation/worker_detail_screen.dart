import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/worker_detail.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../master_data/data/master_data_repository.dart';
import '../../master_data/presentation/common.dart';
import '../data/permission_catalog.dart';
import '../data/worker_repository.dart';
import 'godown_scope_screen.dart';
import 'permissions_screen.dart';
import 'worker_texts.dart';

/// One worker for the owner: what they may do, in which godowns, and
/// suspending or reactivating them.
class WorkerDetailScreen extends ConsumerStatefulWidget {
  const WorkerDetailScreen({super.key, required this.membershipId});

  final String membershipId;

  @override
  ConsumerState<WorkerDetailScreen> createState() => _WorkerDetailScreenState();
}

class _WorkerDetailScreenState extends ConsumerState<WorkerDetailScreen> {
  bool _busy = false;

  void _reload() => ref.invalidate(workerProvider(widget.membershipId));

  Future<void> _open(Widget page) async {
    final saved = await pushPage<Object>(context, page);
    if (saved != null) _reload();
  }

  Future<void> _suspend(WorkerDetail worker) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.workerSuspendTitle),
        content: Text(l10n.workerSuspendConfirm(worker.email ?? '')),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
          FilledButton(
            style: FilledButton.styleFrom(backgroundColor: Theme.of(context).colorScheme.error),
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l10n.workerSuspend),
          ),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(workerRepositoryProvider).suspend(worker);
      _reload();
    } on Object catch (error) {
      if (!mounted) return;
      showFailureSnackBar(context, error);
      final code = AppFailure.from(error).code;
      if (code == ErrorCodes.versionConflict || code == ErrorCodes.notFound) _reload();
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final worker = ref.watch(workerProvider(widget.membershipId));
    return Scaffold(
      appBar: AppBar(title: Text(worker.value?.email ?? '')),
      body: switch (worker) {
        AsyncData(:final value) => RefreshIndicator(
          onRefresh: () => ref.refresh(workerProvider(widget.membershipId).future),
          child: _body(value),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
    );
  }

  Widget _body(WorkerDetail worker) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final muted = TextStyle(color: theme.colorScheme.outline);
    final active = worker.status == workerActive;
    final grants = worker.grants;
    final joined = worker.joinedAt;
    final changePermissions = active
        ? TextButton(
            onPressed: _busy ? null : () => _open(PermissionsScreen(worker: worker)),
            child: Text(l10n.settingsChange),
          )
        : null;
    final changeGodowns = active
        ? TextButton(
            onPressed: _busy ? null : () => _open(GodownScopeScreen(worker: worker)),
            child: Text(l10n.settingsChange),
          )
        : null;
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: active ? BrandAccent.purple : BrandAccent.navy,
          icon: Icons.badge,
          title: worker.email ?? '',
          meta: [
            ?worker.mobile,
            if (joined != null) l10n.workerJoined(LocalDate.fromDateTime(joined.toLocal()).format(locale)),
          ].join(' · '),
          status: StatusChip(label: workerStatusLabel(l10n, worker.status), tone: workerStatusTone(worker.status)),
          footer: active ? null : Text(l10n.workerSuspendedNote, style: TextStyle(color: theme.colorScheme.error)),
        ),
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            DetailRow(l10n.settingsEmail, Text(worker.email ?? '')),
            if (worker.mobile != null) DetailRow(l10n.settingsMobile, Text(worker.mobile!)),
            if (joined != null)
              DetailRow(l10n.workerJoinedLabel, Text(LocalDate.fromDateTime(joined.toLocal()).format(locale))),
          ],
        ),
        DetailSection(
          title: l10n.workerPermissions,
          trailing: changePermissions,
          children: [
            if (grants.isEmpty)
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
                child: Text(l10n.workerNoPermissions, style: muted),
              ),
            for (final entry in permissionCatalog.entries)
              if (entry.value.any(grants.contains))
                ListTile(
                  dense: true,
                  title: Text(entry.key.label(l10n), style: const TextStyle(fontWeight: FontWeight.w600)),
                  subtitle: Text(entry.value.where(grants.contains).map((p) => permissionLabel(l10n, p)).join(', ')),
                ),
          ],
        ),
        DetailSection(
          title: l10n.workerGodowns,
          trailing: changeGodowns,
          children: [_GodownScopeSummary(worker: worker)],
        ),
        const SizedBox(height: 24),
        if (active)
          OutlinedButton.icon(
            style: OutlinedButton.styleFrom(foregroundColor: theme.colorScheme.error),
            onPressed: _busy ? null : () => _suspend(worker),
            icon: const Icon(Icons.block),
            label: Text(l10n.workerSuspend),
          )
        else
          FilledButton.icon(
            onPressed: _busy ? null : () => _open(PermissionsScreen(worker: worker, reactivating: true)),
            icon: const Icon(Icons.restart_alt),
            label: Text(l10n.workerReactivate),
          ),
        if (worker.membershipId != null) AuditTimeline(resourceId: worker.membershipId!, title: worker.email ?? ''),
      ],
    );
  }
}

class _GodownScopeSummary extends ConsumerWidget {
  const _GodownScopeSummary({required this.worker});

  final WorkerDetail worker;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final muted = TextStyle(color: Theme.of(context).colorScheme.outline);
    final scope = worker.godownScope;
    final ids = scope?.godownIds ?? const <String>[];
    final Widget text;
    if (scope?.all ?? false) {
      text = Text(l10n.workerAllGodowns);
    } else if (ids.isEmpty) {
      text = Text(l10n.workerNoGodowns, style: muted);
    } else {
      final names = ref.watch(allGodownsProvider).value;
      text = Text(
        names == null
            ? l10n.workerGodownCount(ids.length)
            : names.where((g) => ids.contains(g.id)).map((g) => g.name ?? '').join(', '),
      );
    }
    return Padding(padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4), child: text);
  }
}
