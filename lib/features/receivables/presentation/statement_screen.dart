import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/statement.dart';
import '../../../core/api/generated/models/statement_entry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../data/receivables_repository.dart';
import 'credit_detail_screen.dart';
import 'invoice_detail_screen.dart';
import 'receivable_texts.dart';

/// A customer's statement: opening balance, every invoice, approved credit
/// note and adjustment with the running balance, and the closing balance,
/// for the whole history or a date range.
class StatementScreen extends ConsumerStatefulWidget {
  const StatementScreen({super.key, required this.customerId, required this.customerName});

  final String customerId;
  final String customerName;

  @override
  ConsumerState<StatementScreen> createState() => _StatementScreenState();
}

class _StatementScreenState extends ConsumerState<StatementScreen> {
  LocalDate? _from;
  LocalDate? _to;
  late Future<Statement> _statement = _load();

  Future<Statement> _load() =>
      ref.read(receivablesRepositoryProvider).statement(widget.customerId, from: _from, to: _to);

  void _reload() => setState(() => _statement = _load());

  Future<void> _pick({required bool from}) async {
    final current = (from ? _from : _to) ?? LocalDate.fromDateTime(DateTime.now());
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(current.year, current.month, current.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(current.year + 1, 12, 31),
    );
    if (picked == null || !mounted) return;
    if (from) {
      _from = LocalDate.fromDateTime(picked);
    } else {
      _to = LocalDate.fromDateTime(picked);
    }
    _reload();
  }

  Future<void> _open(StatementEntry entry) async {
    final id = entry.id;
    final type = entry.type;
    if (id == null || type == null) return;
    final Widget page;
    if (type == InvoiceKind.invoice || type == InvoiceKind.openingBalance) {
      if (!holds(ref, 'INVOICE_READ')) return;
      page = InvoiceDetailScreen(invoiceId: id);
    } else {
      page = CreditDetailScreen(
        kind: type == CreditKind.creditNote.json ? CreditKind.creditNote : CreditKind.adjustment,
        creditId: id,
      );
    }
    await pushPage<void>(context, page);
    if (mounted) _reload();
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Scaffold(
      appBar: AppBar(title: Text(l10n.statementTitle)),
      body: Column(
        children: [
          ListTile(title: Text(widget.customerName, style: Theme.of(context).textTheme.titleMedium)),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: Row(
              children: [
                Expanded(
                  child: _DateChip(
                    label: l10n.statementFrom,
                    value: _from?.format(locale) ?? l10n.statementFromStart,
                    onTap: () => _pick(from: true),
                    onClear: _from == null
                        ? null
                        : () {
                            _from = null;
                            _reload();
                          },
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: _DateChip(
                    label: l10n.statementTo,
                    value: _to?.format(locale) ?? l10n.creditToday,
                    onTap: () => _pick(from: false),
                    onClear: _to == null
                        ? null
                        : () {
                            _to = null;
                            _reload();
                          },
                  ),
                ),
              ],
            ),
          ),
          const Divider(),
          Expanded(
            child: FutureBuilder<Statement>(
              future: _statement,
              builder: (context, snapshot) => switch (snapshot) {
                AsyncSnapshot(:final error?) => ErrorView(error: error, onRetry: _reload),
                AsyncSnapshot(connectionState: ConnectionState.done, :final data?) => RefreshIndicator(
                  onRefresh: () async => _reload(),
                  child: _StatementBody(statement: data, onOpen: _open),
                ),
                _ => const LoadingView(),
              },
            ),
          ),
        ],
      ),
    );
  }
}

class _DateChip extends StatelessWidget {
  const _DateChip({required this.label, required this.value, required this.onTap, this.onClear});

  final String label;
  final String value;
  final VoidCallback onTap;
  final VoidCallback? onClear;

  @override
  Widget build(BuildContext context) => InputDecorator(
    decoration: InputDecoration(labelText: label, isDense: true),
    child: InkWell(
      onTap: onTap,
      child: Row(
        children: [
          Expanded(child: Text(value)),
          if (onClear != null)
            GestureDetector(onTap: onClear, child: const Icon(Icons.clear, size: 18))
          else
            const Icon(Icons.calendar_today_outlined, size: 18),
        ],
      ),
    ),
  );
}

class _StatementBody extends StatelessWidget {
  const _StatementBody({required this.statement, required this.onOpen});

  final Statement statement;
  final ValueChanged<StatementEntry> onOpen;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final money = Localizations.localeOf(context).languageCode;
    final entries = statement.entries ?? const <StatementEntry>[];
    final bold = theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold);
    return ListView(
      padding: const EdgeInsets.only(bottom: 24),
      children: [
        if (statement.from != null) DetailRow(l10n.customerOpeningBalance, MoneyText(statement.openingBalance ?? 0)),
        if (entries.isEmpty)
          Padding(padding: const EdgeInsets.all(16), child: Text(l10n.statementEmpty))
        else
          for (final e in entries)
            ListTile(
              onTap: () => onOpen(e),
              title: Text([statementTypeLabel(l10n, e.type), ?e.number].join(' · ')),
              subtitle: Text(
                [
                  if (LocalDate.tryParse(e.date) case final date?) date.format(locale),
                  l10n.statementBalance(Money.format(e.balance ?? 0, locale: money)),
                ].join(' · '),
              ),
              trailing: (e.credit ?? 0) > 0
                  ? MoneyText(-(e.credit ?? 0), style: TextStyle(color: theme.colorScheme.primary))
                  : MoneyText(e.debit ?? 0),
            ),
        const Divider(),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 4),
          child: Text(
            l10n.statementTotals(
              Money.format(statement.totalDebit ?? 0, locale: money),
              Money.format(statement.totalCredit ?? 0, locale: money),
            ),
            style: theme.textTheme.bodySmall,
          ),
        ),
        DetailRow(l10n.statementClosing, MoneyText(statement.closingBalance ?? 0, style: bold)),
      ],
    );
  }
}
