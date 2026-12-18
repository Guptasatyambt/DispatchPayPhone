import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/credit_view.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../data/receivables_repository.dart';
import 'credit_detail_screen.dart';
import 'credit_editor_screen.dart';
import 'receivable_texts.dart';

/// Credit notes and adjustments, newest first; those waiting for approval
/// come first.
class CreditsScreen extends ConsumerStatefulWidget {
  const CreditsScreen({super.key});

  @override
  ConsumerState<CreditsScreen> createState() => _CreditsScreenState();
}

enum _Filter { pending, approved, rejected, all }

class _CreditsScreenState extends ConsumerState<CreditsScreen> {
  CreditKind _kind = CreditKind.creditNote;
  _Filter _filter = _Filter.pending;
  int _generation = 0;

  String _label(AppLocalizations l10n, _Filter filter) => switch (filter) {
    _Filter.pending => l10n.creditsPending,
    _Filter.approved => l10n.creditApproved,
    _Filter.rejected => l10n.creditRejected,
    _Filter.all => l10n.stockAllTypes,
  };

  Future<void> _open(CreditKind kind, String id) async {
    await pushPage<void>(context, CreditDetailScreen(kind: kind, creditId: id));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _create() async {
    final l10n = context.l10n;
    final kind = _kind;
    final created = await pushPage<CreditCreated>(context, CreditEditorScreen(kind: kind));
    if (created == null || !mounted) return;
    setState(() => _filter = _Filter.pending);
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.creditCreated(created.number))));
    await _open(kind, created.id);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(receivablesRepositoryProvider);
    final kind = _kind;
    final status = switch (_filter) {
      _Filter.pending => CreditStatus.pending,
      _Filter.approved => CreditStatus.approved,
      _Filter.rejected => CreditStatus.rejected,
      _Filter.all => null,
    };
    return DesignScaffold(
      body: PagedListView<CreditView>(
        key: ValueKey((kind, status, _generation)),
        loader: (next) => repository.credits(kind, next, status: status),
        emptyMessage: kind == CreditKind.creditNote ? l10n.creditNotesEmpty : l10n.adjustmentsEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: AppFeature.creditNotes.label(l10n),
          subtitle: l10n.creditsListSubtitle,
          showPeriod: false,
          actions: SegmentedButton<CreditKind>(
            segments: [
              ButtonSegment(value: CreditKind.creditNote, label: Text(l10n.creditNotesTab)),
              ButtonSegment(value: CreditKind.adjustment, label: Text(l10n.adjustmentsTab)),
            ],
            selected: {_kind},
            onSelectionChanged: (value) => setState(() => _kind = value.single),
          ),
          filters: FilterBar(
            pills: FilterPills<_Filter>(
              options: [
                for (final f in _Filter.values)
                  (
                    value: f,
                    label: _label(l10n, f),
                    accent: switch (f) {
                      _Filter.pending => BrandAccent.orange,
                      _Filter.approved => BrandAccent.green,
                      _Filter.rejected => BrandAccent.red,
                      _Filter.all => BrandAccent.navy,
                    },
                    icon: null,
                  ),
              ],
              selected: _filter,
              onSelected: (f) => setState(() => _filter = f),
            ),
          ),
        ),
        itemBuilder: (context, credit) => CreditTile(credit: credit, onTap: () => _open(kind, credit.id!)),
      ),
      floatingActionButton: holds(ref, 'RECEIVABLE_ADJUST')
          ? FloatingActionButton.extended(
              onPressed: _create,
              icon: const Icon(Icons.add),
              label: Text(_kind == CreditKind.creditNote ? l10n.creditNoteNew : l10n.adjustmentNew),
            )
          : null,
    );
  }
}

/// One credit note or adjustment in a list.
class CreditTile extends StatelessWidget {
  const CreditTile({super.key, required this.credit, this.onTap});

  final CreditView credit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final kind = CreditKind.fromJson(credit.kind?.json);
    final date = LocalDate.tryParse(credit.date);
    final status = credit.status?.json;
    return DashboardRow(
      icon: kind == CreditKind.adjustment ? Icons.tune : Icons.rule,
      accent: kind == CreditKind.adjustment ? BrandAccent.purple : BrandAccent.orange,
      title: credit.customer?.name ?? '',
      subtitle: [
        creditTitle(l10n, kind, credit.number),
        creditTypeLabel(l10n, kind, credit.type),
        credit.invoiceNumber ?? (credit.invoiceId == null ? l10n.creditOnAccount : null),
        if (date != null) date.format(locale),
      ].nonNulls.join(' · '),
      badge: StatusChip(label: creditStatusLabel(l10n, status), tone: creditStatusTone(status)),
      trailing: RowAmount(credit.amount ?? 0),
      onTap: onTap,
    );
  }
}
