import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../data/master_data_repository.dart';
import 'common.dart';
import 'master_summary.dart';

const godownNameMaxLength = 120;

/// The godowns in the member's scope. Members with `GODOWN_MANAGE` add and
/// rename them.
class GodownsScreen extends ConsumerStatefulWidget {
  const GodownsScreen({super.key});

  @override
  ConsumerState<GodownsScreen> createState() => _GodownsScreenState();
}

class _GodownsScreenState extends ConsumerState<GodownsScreen> {
  final _list = GlobalKey<PagedListViewState<GodownView>>();

  Future<void> _add() async {
    final l10n = context.l10n;
    final key = CommandKey();
    final created = await showTextEntryDialog<GodownView>(
      context: context,
      title: l10n.godownAdd,
      label: l10n.godownNameLabel,
      maxLength: godownNameMaxLength,
      field: 'name',
      submit: (name) => _send(key, () => ref.read(masterDataRepositoryProvider).createGodown(name, key)),
    );
    if (created != null) await _list.currentState?.refresh();
  }

  Future<void> _rename(GodownView godown) async {
    final l10n = context.l10n;
    final key = CommandKey();
    final renamed = await showTextEntryDialog<GodownView>(
      context: context,
      title: l10n.godownRename,
      label: l10n.godownNameLabel,
      maxLength: godownNameMaxLength,
      field: 'name',
      initial: godown.name ?? '',
      submit: (name) => _send(key, () => ref.read(masterDataRepositoryProvider).renameGodown(godown, name, key)),
    );
    if (renamed != null) await _list.currentState?.refresh();
  }

  /// Runs [command]; a definite refusal makes the next try a new action.
  Future<T> _send<T>(CommandKey key, Future<T> Function() command) async {
    try {
      return await command();
    } on Object catch (error) {
      if (!outcomeUnknown(error)) key.reset();
      rethrow;
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final canManage = holds(ref, 'GODOWN_MANAGE');
    return DesignScaffold(
      body: PagedListView<GodownView>(
        key: _list,
        loader: ref.read(masterDataRepositoryProvider).godowns,
        emptyMessage: l10n.godownsEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: AppFeature.godowns.label(l10n),
          subtitle: l10n.godownsListSubtitle,
          showPeriod: false,
          summary: masterSummaryCards(context, ref, MasterCards.godowns),
        ),
        itemBuilder: (context, godown) => DashboardRow(
          icon: Icons.warehouse,
          accent: BrandAccent.blue,
          title: godown.name ?? '',
          trailing: canManage
              ? Padding(
                  padding: const EdgeInsets.only(right: 12),
                  child: Icon(Icons.edit_outlined, size: 20, color: Theme.of(context).colorScheme.onSurfaceVariant),
                )
              : null,
          onTap: canManage ? () => _rename(godown) : null,
        ),
      ),
      floatingActionButton: canManage
          ? FloatingActionButton.extended(onPressed: _add, icon: const Icon(Icons.add), label: Text(l10n.godownAdd))
          : null,
    );
  }
}
