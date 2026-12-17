import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/dispatch_summary.dart';
import '../../../core/api/generated/models/return_summary.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../sync/presentation/pending_sync.dart';
import '../data/dispatch_repository.dart';
import 'dispatch_quantities_screen.dart';
import 'dispatch_texts.dart';
import 'dispatches_screen.dart';
import 'return_detail_screen.dart';

/// Goods customers sent back, newest first. Those still to inspect come
/// first: their stock is not back until they are inspected.
class ReturnsScreen extends ConsumerStatefulWidget {
  const ReturnsScreen({super.key});

  @override
  ConsumerState<ReturnsScreen> createState() => _ReturnsScreenState();
}

enum _Filter { received, inspected, all }

class _ReturnsScreenState extends ConsumerState<ReturnsScreen> {
  _Filter _filter = _Filter.received;
  int _generation = 0;

  List<String>? get _statuses => switch (_filter) {
    _Filter.received => const [ReturnStatus.received],
    _Filter.inspected => const [ReturnStatus.inspected],
    _Filter.all => null,
  };

  String _label(AppLocalizations l10n, _Filter filter) => switch (filter) {
    _Filter.received => l10n.returnStatusReceived,
    _Filter.inspected => l10n.returnStatusInspected,
    _Filter.all => l10n.stockAllTypes,
  };

  Future<void> _open(String id) async {
    await pushPage<void>(context, ReturnDetailScreen(returnId: id));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _record() async {
    final l10n = context.l10n;
    final picked = await showDispatchPicker(context);
    if (picked == null || !mounted) return;
    try {
      final dispatch = await ref.read(dispatchProvider(picked.id!).future);
      if (!mounted) return;
      final created = await pushPage<Object>(
        context,
        DispatchQuantitiesScreen(dispatch: dispatch, mode: DispatchQuantitiesMode.returnGoods),
      );
      ref.invalidate(dispatchProvider(picked.id!));
      if (created is String && mounted) {
        setState(() => _filter = _Filter.received);
        await _open(created);
      }
    } on Object catch (error) {
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failureMessage(l10n, AppFailure.from(error)))));
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(dispatchRepositoryProvider);
    final statuses = _statuses;
    return Scaffold(
      body: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.fromLTRB(12, 8, 12, 0),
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
            child: PagedListView<ReturnSummary>(
              key: ValueKey((statuses, _generation)),
              loader: (next) => repository.returns(next, statuses: statuses),
              emptyMessage: l10n.returnsEmpty,
              itemBuilder: (context, returned) => ReturnTile(returned: returned, onTap: () => _open(returned.id!)),
            ),
          ),
        ],
      ),
      floatingActionButton: holds(ref, 'RETURN_RECORD') && holds(ref, 'DISPATCH_READ')
          ? FloatingActionButton.extended(
              onPressed: _record,
              icon: const Icon(Icons.add),
              label: Text(l10n.returnRecord),
            )
          : null,
    );
  }
}

/// One return in a list: customer, number, dispatch, date and status.
class ReturnTile extends StatelessWidget {
  const ReturnTile({super.key, required this.returned, this.onTap});

  final ReturnSummary returned;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final status = returned.status?.json;
    final received = returned.receivedAt;
    return ListTile(
      onTap: onTap,
      leading: const Icon(Icons.assignment_return_outlined),
      title: Text(returned.customer?.name ?? ''),
      subtitle: PendingSyncSubtitle(
        recordId: returned.id,
        text: [
          returnTitle(l10n, returned.number),
          if (returned.dispatch?.number != null) l10n.returnForDispatch(returned.dispatch!.number!),
          if (received != null) LocalDate.fromDateTime(received.toLocal()).format(locale),
        ].join(' · '),
      ),
      trailing: StatusChip(label: returnStatusLabel(l10n, status), tone: returnStatusTone(status)),
    );
  }
}

/// Picks a confirmed dispatch, searching by number.
Future<DispatchSummary?> showDispatchPicker(BuildContext context) => showModalBottomSheet<DispatchSummary>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (context) => const _DispatchPicker(),
);

class _DispatchPicker extends ConsumerStatefulWidget {
  const _DispatchPicker();

  @override
  ConsumerState<_DispatchPicker> createState() => _DispatchPickerState();
}

class _DispatchPickerState extends ConsumerState<_DispatchPicker> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(dispatchRepositoryProvider);
    final query = _query;
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.8,
      child: Column(
        children: [
          ListTile(title: Text(l10n.returnsPickDispatch, style: Theme.of(context).textTheme.titleMedium)),
          SearchBox(hint: l10n.dispatchesSearchHint, onChanged: (q) => setState(() => _query = q)),
          Expanded(
            child: PagedListView<DispatchSummary>(
              key: ValueKey(query),
              loader: (next) => repository.dispatches(next, statuses: const [DispatchStatus.confirmed], query: query),
              emptyMessage: l10n.returnsNoDispatches,
              itemBuilder: (context, dispatch) =>
                  DispatchTile(dispatch: dispatch, onTap: () => Navigator.of(context).pop(dispatch)),
            ),
          ),
        ],
      ),
    );
  }
}
