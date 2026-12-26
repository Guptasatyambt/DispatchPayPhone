import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/dispatch_summary.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../orders/presentation/sales_summary.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/dispatch_repository.dart';
import 'dispatch_detail_screen.dart';
import 'dispatch_editor_screen.dart';
import 'dispatch_texts.dart';

/// Dispatches, newest first, with a search by number and a filter by
/// status. Drafts come first: they are what is waiting to be confirmed.
class DispatchesScreen extends ConsumerStatefulWidget {
  const DispatchesScreen({super.key});

  @override
  ConsumerState<DispatchesScreen> createState() => _DispatchesScreenState();
}

enum _Filter { draft, confirmed, reversed, cancelled, all }

class _DispatchesScreenState extends ConsumerState<DispatchesScreen> {
  String _query = '';
  _Filter _filter = _Filter.draft;

  /// Bumped when coming back from a dispatch, so the list loads again.
  int _generation = 0;

  /// Keeps the search field (and its keyboard) while the list reloads.
  final _searchKey = GlobalKey();

  List<String>? get _statuses => switch (_filter) {
    _Filter.draft => const [DispatchStatus.draft],
    _Filter.confirmed => const [DispatchStatus.confirmed],
    _Filter.reversed => const [DispatchStatus.reversed],
    _Filter.cancelled => const [DispatchStatus.cancelled],
    _Filter.all => null,
  };

  String _label(AppLocalizations l10n, _Filter filter) => switch (filter) {
    _Filter.draft => l10n.ordersFilterDrafts,
    _Filter.confirmed => l10n.dispatchStatusDispatched,
    _Filter.reversed => l10n.dispatchStatusReversed,
    _Filter.cancelled => l10n.orderStatusCancelled,
    _Filter.all => l10n.stockAllTypes,
  };

  Future<void> _open(String id) async {
    await pushPage<void>(context, DispatchDetailScreen(dispatchId: id));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _create() async {
    final created = await pushPage<String>(context, const DispatchEditorScreen());
    if (created != null && mounted) {
      setState(() => _filter = _Filter.draft);
      await _open(created);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(dispatchRepositoryProvider);
    final statuses = _statuses;
    final query = _query;
    return DesignScaffold(
      body: PagedListView<DispatchSummary>(
        key: ValueKey((statuses, query, _generation)),
        loader: (next) => repository.dispatches(next, statuses: statuses, query: query),
        emptyMessage: l10n.dispatchesEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: AppFeature.dispatches.label(l10n),
          subtitle: l10n.dispatchesListSubtitle,
          summary: salesSummaryCards(context, ref, SalesCards.dispatches),
          search: DesignSearchField(
            key: _searchKey,
            hint: l10n.dispatchesSearchHint,
            initial: query,
            onChanged: (q) => setState(() => _query = q),
          ),
          filters: FilterBar(
            pills: FilterPills<_Filter>(
              options: [
                for (final filter in _Filter.values)
                  (value: filter, label: _label(l10n, filter), accent: _accent(filter), icon: null),
              ],
              selected: _filter,
              onSelected: (f) => setState(() => _filter = f),
            ),
          ),
        ),
        itemBuilder: (context, dispatch) => DispatchTile(dispatch: dispatch, onTap: () => _open(dispatch.id!)),
      ),
      floatingActionButton: holds(ref, 'DISPATCH_CREATE')
          ? FloatingActionButton.extended(
              onPressed: _create,
              icon: const Icon(Icons.add),
              label: Text(l10n.dispatchNew),
            )
          : null,
    );
  }

  BrandAccent _accent(_Filter filter) => switch (filter) {
    _Filter.draft => BrandAccent.orange,
    _Filter.confirmed => BrandAccent.green,
    _Filter.reversed || _Filter.cancelled => BrandAccent.red,
    _Filter.all => BrandAccent.navy,
  };
}

/// The accent of a dispatch by its status.
BrandAccent dispatchAccent(String? status) => switch (status) {
  DispatchStatus.draft => BrandAccent.orange,
  DispatchStatus.reversed || DispatchStatus.cancelled => BrandAccent.red,
  _ => BrandAccent.blue,
};

/// One dispatch in a list: customer, number, order, godown, date and status.
class DispatchTile extends StatelessWidget {
  const DispatchTile({super.key, required this.dispatch, this.onTap});

  final DispatchSummary dispatch;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date =
        LocalDate.tryParse(dispatch.dispatchDate) ??
        (dispatch.createdAt == null ? null : LocalDate.fromDateTime(dispatch.createdAt!.toLocal()));
    final status = dispatch.status?.json;
    return DashboardRow(
      icon: Icons.local_shipping,
      accent: dispatchAccent(status),
      solidBadge: status == DispatchStatus.confirmed,
      title: dispatch.customer?.name ?? '',
      subtitle: [
        dispatchTitle(l10n, dispatch.number),
        dispatch.orderNumber == null ? l10n.dispatchDirect : l10n.dispatchForOrder(dispatch.orderNumber!),
        ?dispatch.godownName,
        if (date != null) date.format(locale),
      ].join(' · '),
      badge: Wrap(
        spacing: 4,
        runSpacing: 4,
        children: [
          StatusChip(label: dispatchStatusLabel(l10n, status), tone: dispatchStatusTone(status)),
          PendingSyncChip(recordId: dispatch.id),
        ],
      ),
      onTap: onTap,
    );
  }
}
