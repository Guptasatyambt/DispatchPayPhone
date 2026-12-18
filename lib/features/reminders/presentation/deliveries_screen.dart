import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';

import '../../../core/api/generated/models/sms_delivery_view.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../receivables/presentation/invoice_detail_screen.dart';
import '../data/reminders_repository.dart';
import 'reminder_texts.dart';

/// The business's SMS reminders, newest first, by status; only one
/// customer's when [customerId] is given.
class DeliveriesScreen extends ConsumerStatefulWidget {
  const DeliveriesScreen({super.key, this.customerId, this.customerName});

  final String? customerId;
  final String? customerName;

  @override
  ConsumerState<DeliveriesScreen> createState() => _DeliveriesScreenState();
}

class _DeliveriesScreenState extends ConsumerState<DeliveriesScreen> {
  DeliveryStatus? _status;
  int _generation = 0;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(remindersRepositoryProvider);
    final status = _status;
    return DesignScaffold(
      title: widget.customerName == null ? l10n.deliveriesTitle : '${l10n.deliveriesTitle} · ${widget.customerName}',
      body: RefreshIndicator(
        onRefresh: () async => setState(() => _generation++),
        child: PagedListView<SmsDeliveryView>(
          key: ValueKey((status, _generation)),
          loader: (next) => repository.deliveries(next, status: status, customerId: widget.customerId),
          emptyMessage: l10n.deliveriesEmpty,
          separated: false,
          padding: designListPadding,
          header: ListPageHeader(
            filters: FilterBar(
              pills: FilterPills<DeliveryStatus?>(
                options: [
                  (value: null, label: l10n.notificationsAll, accent: BrandAccent.navy, icon: Icons.apps),
                  for (final s in DeliveryStatus.values)
                    (
                      value: s,
                      label: deliveryState(l10n, s.wire).$1,
                      accent: toneAccent(deliveryState(l10n, s.wire).$2),
                      icon: null,
                    ),
                ],
                selected: status,
                onSelected: (s) => setState(() => _status = s),
              ),
            ),
          ),
          itemBuilder: (context, d) => DeliveryTile(
            delivery: d,
            showCustomer: widget.customerId == null,
            onTap: () => pushPage<void>(context, DeliveryDetailScreen(delivery: d)),
          ),
        ),
      ),
    );
  }
}

/// One reminder: customer (or invoice), when it is for, and why it waits or was skipped.
class DeliveryTile extends StatelessWidget {
  const DeliveryTile({super.key, required this.delivery, required this.showCustomer, required this.onTap});

  final SmsDeliveryView delivery;
  final bool showCustomer;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (label, tone) = deliveryState(l10n, delivery.status?.json);
    final planned = LocalDate.tryParse(delivery.plannedFor);
    final reason = delivery.reason;
    return DashboardRow(
      onTap: onTap,
      icon: Icons.sms,
      accent: toneAccent(tone),
      title: showCustomer ? delivery.customerName ?? '' : delivery.invoiceNumber ?? '',
      subtitle: [
        if (showCustomer && delivery.invoiceNumber != null) delivery.invoiceNumber!,
        if (planned != null) planned.format(locale),
        if (delivery.offsetDays != null) offsetLabel(l10n, delivery.offsetDays!),
        if (reason != null) deliveryReason(l10n, reason),
      ].join(' · '),
      badge: StatusChip(label: label, tone: tone),
    );
  }
}

/// Everything known about one reminder, with each send attempt.
class DeliveryDetailScreen extends ConsumerWidget {
  const DeliveryDetailScreen({super.key, required this.delivery});

  final SmsDeliveryView delivery;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    String at(DateTime t) => DateFormat.yMMMd(locale).add_jm().format(t.toLocal());
    final (label, tone) = deliveryState(l10n, delivery.status?.json);
    final planned = LocalDate.tryParse(delivery.plannedFor);
    final attempts = delivery.attemptLog ?? const [];
    final invoiceId = delivery.invoiceId;
    final canOpenInvoice = invoiceId != null && holds(ref, 'INVOICE_READ');
    return Scaffold(
      appBar: AppBar(title: Text(delivery.customerName ?? l10n.deliveriesTitle)),
      body: ListView(
        padding: designPagePadding,
        children: [
          HeroCard(
            accent: toneAccent(tone),
            icon: Icons.sms,
            title: delivery.ruleName ?? '',
            meta: delivery.offsetDays == null ? null : offsetLabel(l10n, delivery.offsetDays!),
            status: StatusChip(label: label, tone: tone),
            footer: delivery.reason == null
                ? null
                : Text(deliveryReason(l10n, delivery.reason!), style: theme.textTheme.bodyMedium),
          ),
          if (delivery.invoiceNumber != null) ...[
            const SizedBox(height: 12),
            DashboardRow(
              icon: Icons.request_quote,
              accent: BrandAccent.blue,
              title: delivery.invoiceNumber!,
              onTap: canOpenInvoice ? () => pushPage<void>(context, InvoiceDetailScreen(invoiceId: invoiceId)) : null,
            ),
          ],
          DetailSection(
            title: l10n.payDetailsTitle,
            children: [
              if (delivery.phone != null) DetailRow(l10n.customerPhone, Text(delivery.phone!)),
              if (planned != null) DetailRow(l10n.deliveryPlannedFor, Text(planned.format(locale))),
              if (delivery.sentAt != null) DetailRow(l10n.deliverySentAt, Text(at(delivery.sentAt!))),
              if (delivery.nextAttemptAt != null && delivery.sentAt == null)
                DetailRow(l10n.deliveryNextTry, Text(at(delivery.nextAttemptAt!))),
              if (delivery.providerStatus != null)
                DetailRow(l10n.deliveryProviderStatus, Text(delivery.providerStatus!)),
              if (delivery.lastError != null) DetailRow(l10n.deliveryError, Text(delivery.lastError!)),
            ],
          ),
          if (attempts.isNotEmpty)
            DetailSection(
              title: l10n.deliveryAttempts(delivery.attempts ?? attempts.length),
              children: [
                for (final a in attempts)
                  ListTile(
                    dense: true,
                    leading: CircleAvatar(radius: 14, child: Text((a.attempt ?? 0).toString())),
                    title: Text(
                      [attemptOutcome(l10n, a.outcome), ?a.providerStatus].where((s) => s.isNotEmpty).join(' · '),
                    ),
                    subtitle: Text([if (a.attemptedAt != null) at(a.attemptedAt!), ?a.error].join('\n')),
                  ),
              ],
            )
          else
            DashboardSectionTitle(l10n.deliveryAttempts(delivery.attempts ?? 0)),
        ],
      ),
    );
  }
}
