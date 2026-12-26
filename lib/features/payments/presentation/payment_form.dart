import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/payment_claim_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../receivables/presentation/invoices_screen.dart';
import '../../receivables/presentation/receivable_texts.dart';
import '../data/payments_repository.dart';
import 'payment_texts.dart';

/// A form field that opens a picker (customer, invoice, account …).
class PickerField extends StatelessWidget {
  const PickerField({super.key, required this.label, required this.text, this.error, this.onTap, this.trailing});

  final String label;
  final String text;
  final String? error;

  /// Null shows the field as fixed.
  final VoidCallback? onTap;
  final Widget? trailing;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    borderRadius: BorderRadius.circular(12),
    child: InputDecorator(
      decoration: InputDecoration(
        labelText: label,
        errorText: error,
        enabled: onTap != null,
        suffixIcon: onTap != null ? const Icon(Icons.expand_more) : null,
      ),
      child: Row(
        children: [
          Expanded(child: Text(text, maxLines: 2, overflow: TextOverflow.ellipsis)),
          ?trailing,
        ],
      ),
    ),
  );
}

/// An amount in rupees.
class MoneyField extends StatelessWidget {
  const MoneyField({super.key, required this.controller, required this.label, this.error, this.enabled = true});

  final TextEditingController controller;
  final String label;
  final String? error;
  final bool enabled;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    enabled: enabled,
    keyboardType: const TextInputType.numberWithOptions(decimal: true),
    inputFormatters: [FilteringTextInputFormatter.allow(RegExp(r'[0-9.,]'))],
    decoration: InputDecoration(
      labelText: label,
      prefixText: '₹ ', // l10n-ignore
      errorText: error,
    ),
  );
}

/// An optional note of up to 500 characters.
class NoteField extends StatelessWidget {
  const NoteField({super.key, required this.controller, this.enabled = true, this.label, this.error});

  final TextEditingController controller;
  final bool enabled;

  /// Defaults to "Note".
  final String? label;
  final String? error;

  @override
  Widget build(BuildContext context) => TextField(
    controller: controller,
    enabled: enabled,
    maxLength: 500,
    maxLines: 3,
    minLines: 1,
    decoration: InputDecoration(labelText: label ?? context.l10n.stockNote, errorText: error),
  );
}

/// A date row: [emptyText] (usually "Today") until one is picked.
class DateTile extends StatelessWidget {
  const DateTile({
    super.key,
    required this.label,
    required this.date,
    required this.emptyText,
    required this.onChanged,
    this.enabled = true,
    this.clearable = true,
    this.error,
  });

  final String label;
  final LocalDate? date;
  final String emptyText;
  final ValueChanged<LocalDate?> onChanged;
  final bool enabled;
  final bool clearable;
  final String? error;

  Future<void> _pick(BuildContext context) async {
    final start = date ?? LocalDate.fromDateTime(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(start.year, start.month, start.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(start.year + 2, 12, 31),
    );
    if (picked != null) onChanged(LocalDate.fromDateTime(picked));
  }

  @override
  Widget build(BuildContext context) {
    final locale = Localizations.localeOf(context).toLanguageTag();
    final date = this.date;
    return InkWell(
      onTap: enabled ? () => _pick(context) : null,
      borderRadius: BorderRadius.circular(12),
      child: InputDecorator(
        decoration: InputDecoration(
          labelText: label,
          errorText: error,
          enabled: enabled,
          prefixIcon: const Icon(Icons.calendar_today_outlined, size: 20),
          suffixIcon: date != null && clearable && enabled
              ? IconButton(
                  icon: const Icon(Icons.clear),
                  tooltip: MaterialLocalizations.of(context).deleteButtonTooltip,
                  onPressed: () => onChanged(null),
                )
              : null,
        ),
        child: Text(date?.format(locale) ?? emptyText),
      ),
    );
  }
}

/// Asks for a reason (or an optional note) before an action; null when cancelled.
Future<String?> showReasonDialog(
  BuildContext context, {
  required String title,
  required String body,
  required String action,
  required String fieldLabel,
  bool required = true,
  bool destructive = false,
}) => showDialog<String>(
  context: context,
  builder: (context) => _ReasonDialog(
    title: title,
    body: body,
    action: action,
    fieldLabel: fieldLabel,
    required: required,
    destructive: destructive,
  ),
);

class _ReasonDialog extends StatefulWidget {
  const _ReasonDialog({
    required this.title,
    required this.body,
    required this.action,
    required this.fieldLabel,
    required this.required,
    required this.destructive,
  });

  final String title;
  final String body;
  final String action;
  final String fieldLabel;
  final bool required;
  final bool destructive;

  @override
  State<_ReasonDialog> createState() => _ReasonDialogState();
}

class _ReasonDialogState extends State<_ReasonDialog> {
  final _text = TextEditingController();
  String? _error;

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  void _submit() {
    if (widget.required && _text.text.trim().isEmpty) {
      setState(() => _error = context.l10n.payReasonRequired);
      return;
    }
    Navigator.of(context).pop(_text.text.trim());
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final scheme = Theme.of(context).colorScheme;
    return AlertDialog(
      title: Text(widget.title),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(widget.body),
            const SizedBox(height: 12),
            TextField(
              controller: _text,
              autofocus: true,
              maxLength: 500,
              maxLines: 3,
              minLines: 1,
              decoration: InputDecoration(labelText: widget.fieldLabel, errorText: _error),
            ),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonCancel)),
        FilledButton(
          style: widget.destructive ? FilledButton.styleFrom(backgroundColor: scheme.error) : null,
          onPressed: _submit,
          child: Text(widget.action),
        ),
      ],
    );
  }
}

/// One open invoice a payment is applied to.
class ShareEntry {
  ShareEntry({required this.invoiceId, required this.label, required this.outstanding, int? amount})
    : amount = TextEditingController(text: amount == null ? '' : Money.toInputText(amount));

  final String invoiceId;
  final String label;
  final int outstanding;
  final TextEditingController amount;
  String? error;
}

/// The invoices a payment is being applied to, and how much to each.
class SharesController extends ChangeNotifier {
  final entries = <ShareEntry>[];

  void add(ShareEntry entry) {
    if (entries.any((e) => e.invoiceId == entry.invoiceId)) return;
    entries.add(entry);
    notifyListeners();
  }

  void remove(ShareEntry entry) {
    entries.remove(entry);
    entry.amount.dispose();
    notifyListeners();
  }

  void clear() {
    for (final e in entries) {
      e.amount.dispose();
    }
    entries.clear();
    notifyListeners();
  }

  /// The paise in the boxes so far (unreadable ones count as nothing).
  int get total => entries.fold(0, (sum, e) => sum + (Money.tryParseRupees(e.amount.text) ?? 0));

  /// The shares, or null after marking what is wrong. Nothing may go beyond
  /// an invoice's outstanding, and all together not beyond [available].
  List<InvoiceShare>? validate(AppLocalizations l10n, {required int available}) {
    var ok = true;
    for (final e in entries) {
      final amount = Money.tryParseRupees(e.amount.text);
      e.error = amount == null || amount <= 0
          ? l10n.creditAmountInvalid
          : amount > e.outstanding
          ? l10n.shareOverOutstanding
          : null;
      ok &= e.error == null;
    }
    notifyListeners();
    if (!ok) return null;
    if (total > available) return null;
    return [for (final e in entries) (invoiceId: e.invoiceId, amount: Money.tryParseRupees(e.amount.text)!)];
  }

  @override
  void dispose() {
    for (final e in entries) {
      e.amount.dispose();
    }
    super.dispose();
  }
}

/// Lets the user apply a payment to some of the customer's open invoices
/// now; what is left stays with the customer to apply later.
class SharesEditor extends StatelessWidget {
  const SharesEditor({
    super.key,
    required this.controller,
    required this.customerId,
    required this.available,
    this.enabled = true,
  });

  final SharesController controller;
  final String? customerId;

  /// The paise that may be applied (the payment's amount); null while unknown.
  final int? available;
  final bool enabled;

  Future<void> _add(BuildContext context) async {
    final l10n = context.l10n;
    final invoice = await showInvoicePicker(context, customerId: customerId!);
    if (invoice == null) return;
    final outstanding = invoice.outstandingAmount ?? 0;
    final left = (available ?? 0) - controller.total;
    controller.add(
      ShareEntry(
        invoiceId: invoice.id!,
        label: invoiceTitle(l10n, invoice.number, invoice.kind?.json),
        outstanding: outstanding,
        amount: left > 0 ? (left < outstanding ? left : outstanding) : null,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).languageCode;
    return ListenableBuilder(
      listenable: controller,
      builder: (context, _) {
        final total = controller.total;
        final over = available != null && total > available!;
        return FormSection(
          title: l10n.sharesTitle,
          help: l10n.sharesHelp,
          children: [
            for (final e in controller.entries)
              Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    flex: 3,
                    child: Padding(
                      padding: const EdgeInsets.only(top: 12),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(e.label),
                          Text(
                            l10n.invoiceOutstandingShort(Money.format(e.outstanding, locale: locale)),
                            style: theme.textTheme.bodySmall,
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    flex: 2,
                    child: MoneyField(
                      controller: e.amount,
                      label: l10n.orderChargeAmount,
                      error: e.error,
                      enabled: enabled,
                    ),
                  ),
                  IconButton(
                    tooltip: l10n.sharesRemove,
                    icon: const Icon(Icons.close),
                    onPressed: enabled ? () => controller.remove(e) : null,
                  ),
                ],
              ),
            if (available != null && controller.entries.isNotEmpty && total != available)
              Text(
                over
                    ? l10n.sharesOver(Money.format(available!, locale: locale))
                    : l10n.sharesLeft(Money.format(available! - total, locale: locale)),
                style: over ? TextStyle(color: theme.colorScheme.error) : theme.textTheme.bodySmall,
              ),
            Align(
              alignment: AlignmentDirectional.centerStart,
              child: TextButton.icon(
                icon: const Icon(Icons.add),
                label: Text(l10n.sharesAdd),
                onPressed: enabled && customerId != null ? () => _add(context) : null,
              ),
            ),
          ],
        );
      },
    );
  }
}

/// Runs one command of a detail page: on success shows [done] and returns
/// the result; on failure explains why and returns null. The key is kept
/// only when the outcome is unknown, so a retry is not done twice.
Future<T?> runCommand<T>(BuildContext context, CommandKey key, Future<T> Function() action, {String? done}) async {
  try {
    final result = await action();
    key.reset();
    if (done != null && context.mounted) {
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(done)));
    }
    return result;
  } on Object catch (error) {
    if (!outcomeUnknown(error)) key.reset();
    if (context.mounted) {
      final l10n = context.l10n;
      await showDialog<void>(
        context: context,
        builder: (context) => AlertDialog(
          content: Text(failureMessage(l10n, AppFailure.from(error))),
          actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
        ),
      );
    }
    return null;
  }
}

/// Lets the user pick one of the customer's open claims this money answers;
/// null when dismissed. [methods] limits which claims fit.
Future<PaymentClaimView?> showClaimPicker(
  BuildContext context, {
  required String customerId,
  required Set<String> methods,
}) => showModalBottomSheet<PaymentClaimView>(
  context: context,
  isScrollControlled: true,
  useSafeArea: true,
  builder: (context) => _ClaimPicker(customerId: customerId, methods: methods),
);

class _ClaimPicker extends ConsumerWidget {
  const _ClaimPicker({required this.customerId, required this.methods});

  final String customerId;
  final Set<String> methods;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final repository = ref.read(paymentsRepositoryProvider);
    return SizedBox(
      height: MediaQuery.sizeOf(context).height * 0.7,
      child: Column(
        children: [
          ListTile(title: Text(l10n.claimChoose, style: Theme.of(context).textTheme.titleMedium)),
          Expanded(
            child: PagedListView<PaymentClaimView>(
              loader: (next) async {
                final chunk = await repository.claims(next, status: ClaimStatus.submitted, customerId: customerId);
                return PageChunk(chunk.items.where((c) => methods.contains(c.method?.json)).toList(), next: chunk.next);
              },
              emptyMessage: l10n.claimsNoneToPick,
              itemBuilder: (context, claim) => ListTile(
                leading: const Icon(Icons.fact_check_outlined),
                title: Text(claim.number ?? ''),
                subtitle: Text(
                  [
                    methodLabel(l10n, claim.method?.json),
                    claim.reference,
                    LocalDate.tryParse(claim.paidOn)?.format(locale),
                  ].nonNulls.join(' · '),
                ),
                trailing: MoneyText(claim.amount ?? 0),
                onTap: () => Navigator.of(context).pop(claim),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
