import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/dispatch_view.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/dashboard.dart';
import '../../dispatches/data/dispatch_repository.dart';
import '../../master_data/presentation/common.dart';
import '../data/receivables_repository.dart';
import 'invoice_detail_screen.dart';
import 'invoices_screen.dart';
import 'link_invoice_screen.dart';

/// The invoices a dispatched dispatch is linked to, on the dispatch's page.
/// Confirming a dispatch invoices it; a dispatch confirmed before that has
/// no invoice and is linked to one made elsewhere here (never twice).
/// Shown to members who can see invoices.
class DispatchInvoicesSection extends ConsumerWidget {
  const DispatchInvoicesSection({super.key, required this.dispatch});

  final DispatchView dispatch;

  Future<void> _link(BuildContext context, WidgetRef ref) async {
    final l10n = context.l10n;
    final linked = await pushPage<({String id, String number})>(context, LinkInvoiceScreen(dispatch: dispatch));
    if (linked == null || !context.mounted) return;
    ref.invalidate(invoiceSuggestionProvider(dispatch.id!));
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(SnackBar(content: Text(l10n.invoiceLinked(linked.number))));
    await pushPage<void>(context, InvoiceDetailScreen(invoiceId: linked.id));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final status = dispatch.status?.json;
    if (dispatch.id == null ||
        (status != DispatchStatus.confirmed && status != DispatchStatus.reversed) ||
        !holds(ref, 'INVOICE_READ')) {
      return const SizedBox.shrink();
    }
    final suggestion = ref.watch(invoiceSuggestionProvider(dispatch.id!));
    final linked = suggestion.value?.linkedInvoices ?? const [];
    final canLink =
        status == DispatchStatus.confirmed && holds(ref, 'INVOICE_MANAGE') && suggestion.hasValue && linked.isEmpty;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.end,
          children: [
            Expanded(child: DashboardSectionTitle(l10n.featureInvoices)),
            if (canLink) TextButton(onPressed: () => _link(context, ref), child: Text(l10n.invoiceLink)),
          ],
        ),
        switch (suggestion) {
          AsyncError(:final error) => ErrorView(
            error: error,
            onRetry: () => ref.invalidate(invoiceSuggestionProvider(dispatch.id!)),
          ),
          AsyncData() when linked.isEmpty => Padding(
            padding: const EdgeInsets.symmetric(vertical: 4),
            child: Text(l10n.invoicesEmpty, style: Theme.of(context).textTheme.bodySmall),
          ),
          AsyncData() => Column(
            children: [
              for (final invoice in linked)
                InvoiceTile(
                  invoice: invoice,
                  onTap: () => pushPage<void>(context, InvoiceDetailScreen(invoiceId: invoice.id!)),
                ),
            ],
          ),
          _ => const Padding(
            padding: EdgeInsets.all(16),
            child: Center(child: CircularProgressIndicator()),
          ),
        },
      ],
    );
  }
}
