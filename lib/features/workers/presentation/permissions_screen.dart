import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/worker_detail.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/future_update.dart';
import '../../master_data/presentation/common.dart';
import '../data/permission_catalog.dart';
import '../data/worker_repository.dart';
import 'worker_texts.dart';

/// Chooses what a worker may do, grouped by area. Saving shows a review of
/// what changes first. With [reactivating], it also lets a suspended worker
/// back in: only the permissions ticked here are given back.
///
/// Pops with the updated [WorkerDetail].
class PermissionsScreen extends ConsumerStatefulWidget {
  const PermissionsScreen({super.key, required this.worker, this.reactivating = false});

  final WorkerDetail worker;
  final bool reactivating;

  @override
  ConsumerState<PermissionsScreen> createState() => _PermissionsScreenState();
}

class _PermissionsScreenState extends ConsumerState<PermissionsScreen> {
  // Permissions of features not built yet are never kept or granted.
  late final Set<String> _before = widget.worker.grants.where((p) => !isFuturePermission(p)).toSet();
  late Set<String> _grants = {..._before};
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  void _toggle(String permission, bool granted) =>
      setState(() => _grants = toggleGrant(_grants, permission, granted: granted));

  Future<void> _review() async {
    final l10n = context.l10n;
    final added = inCatalogOrder(_grants.difference(_before));
    final removed = inCatalogOrder(_before.difference(_grants));
    if (!widget.reactivating && added.isEmpty && removed.isEmpty) {
      Navigator.of(context).pop();
      return;
    }
    final theme = Theme.of(context);
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(widget.reactivating ? l10n.workerReactivateReviewTitle : l10n.workerReviewTitle),
        content: SingleChildScrollView(
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.reactivating
                    ? l10n.workerReactivateReview(widget.worker.email ?? '', _grants.length)
                    : l10n.workerReviewIntro(widget.worker.email ?? ''),
              ),
              if (widget.reactivating) ...[
                const SizedBox(height: 8),
                for (final p in inCatalogOrder(_grants)) Text('•  ${permissionLabel(l10n, p)}'), // l10n-ignore
              ] else ...[
                if (added.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(l10n.workerReviewAdded, style: theme.textTheme.titleSmall),
                  for (final p in added) Text('+  ${permissionLabel(l10n, p)}'), // l10n-ignore
                ],
                if (removed.isNotEmpty) ...[
                  const SizedBox(height: 12),
                  Text(l10n.workerReviewRemoved, style: theme.textTheme.titleSmall),
                  for (final p in removed)
                    Text(
                      '−  ${permissionLabel(l10n, p)}', // l10n-ignore
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                ],
              ],
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.workerReviewBack)),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(widget.reactivating ? l10n.workerReactivate : l10n.commonSave),
          ),
        ],
      ),
    );
    if (confirmed == true && mounted) await _save();
  }

  Future<void> _save() async {
    final repository = ref.read(workerRepositoryProvider);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final saved = widget.reactivating
          ? await repository.reactivate(widget.worker, _grants, _key)
          : await repository.replacePermissions(widget.worker, _grants, _key);
      if (mounted) Navigator.of(context).pop(saved);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      if (failure.code == ErrorCodes.versionConflict) {
        // Someone changed this worker's access meanwhile: start from the latest.
        ref.invalidate(workerProvider(widget.worker.membershipId!));
        setState(() => _busy = false);
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(context.l10n.errorVersionConflict),
            actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(context.l10n.commonOk))],
          ),
        );
        if (mounted) Navigator.of(context).pop();
        return;
      }
      setState(() => _error = errorText(context.l10n, failure));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    return Scaffold(
      appBar: AppBar(title: Text(widget.reactivating ? l10n.workerReactivate : l10n.workerPermissions)),
      body: ListView(
        padding: const EdgeInsets.only(bottom: 16),
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
            child: Text(
              widget.reactivating
                  ? l10n.workerReactivateIntro(widget.worker.email ?? '')
                  : l10n.workerPermissionsIntro(widget.worker.email ?? ''),
            ),
          ),
          for (final entry in permissionCatalog.entries) ...[
            SectionHeader(entry.key.label(l10n)),
            for (final permission in entry.value)
              if (isFuturePermission(permission))
                CheckboxListTile(
                  value: false,
                  onChanged: null,
                  title: Text(permissionLabel(l10n, permission)),
                  subtitle: const Align(alignment: AlignmentDirectional.centerStart, child: FutureUpdateBadge()),
                )
              else
                CheckboxListTile(
                  value: _grants.contains(permission),
                  onChanged: _busy ? null : (v) => _toggle(permission, v ?? false),
                  title: Text(permissionLabel(l10n, permission)),
                  subtitle: requiredWith(permission).isEmpty
                      ? null
                      : Text(
                          l10n.workerPermissionNeeds(
                            requiredWith(permission).map((p) => permissionLabel(l10n, p)).join(', '),
                          ),
                        ),
                ),
          ],
          if (_error != null)
            Padding(
              padding: const EdgeInsets.all(16),
              child: Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
            ),
        ],
      ),
      bottomNavigationBar: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: BusyButton(busy: _busy, onPressed: _review, label: l10n.workerReviewChanges),
        ),
      ),
    );
  }
}
