import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/dispatch_summary.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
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
    return Scaffold(
      body: Column(
        children: [
          SearchBox(hint: l10n.dispatchesSearchHint, onChanged: (q) => setState(() => _query = q)),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                for (final filter in _Filter.values)
                  Padding(
                    padding: const EdgeInsets.only(right: 8),
                    child: ChoiceChip(
                      label: Text(_label(l10n, filter)),
                      selected: _filter == filter,
                      onSelected: (_) => setState(() => _filter = filter),
                    ),
                  ),
              ],
            ),
          ),
          const Divider(height: 1),
          Expanded(
            child: PagedListView<DispatchSummary>(
              key: ValueKey((statuses, query, _generation)),
              loader: (next) => repository.dispatches(next, statuses: statuses, query: query),
              emptyMessage: l10n.dispatchesEmpty,
              itemBuilder: (context, dispatch) => DispatchTile(dispatch: dispatch, onTap: () => _open(dispatch.id!)),
            ),
          ),
        ],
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
}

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
    return ListTile(
      onTap: onTap,
      leading: const Icon(Icons.local_shipping_outlined),
      title: Text(dispatch.customer?.name ?? ''),
      subtitle: PendingSyncSubtitle(
        recordId: dispatch.id,
        text: [
          dispatchTitle(l10n, dispatch.number),
          dispatch.orderNumber == null ? l10n.dispatchDirect : l10n.dispatchForOrder(dispatch.orderNumber!),
          ?dispatch.godownName,
          if (date != null) date.format(locale),
        ].join(' · '),
      ),
      trailing: StatusChip(label: dispatchStatusLabel(l10n, status), tone: dispatchStatusTone(status)),
    );
  }
}
