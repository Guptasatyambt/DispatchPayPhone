import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/statement.dart';
import '../../../core/api/generated/models/statement_entry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/payments_screen.dart';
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
    } else if (isReceiptEntry(type)) {
      if (!holds(ref, 'PAYMENT_READ')) return;
      page = PaymentDetailScreen(recordId: id);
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
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: DashboardHeader(title: widget.customerName, showPeriod: false),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 12, 16, 4),
            child: Row(
              children: [
                Expanded(
                  child: DateFieldChip(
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
                  child: DateFieldChip(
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
      padding: designPagePadding,
      children: [
        TwoColumnGrid(
          children: [
            if (statement.from != null)
              _Figure(
                accent: BrandAccent.navy,
                icon: Icons.history,
                title: l10n.customerOpeningBalance,
                paise: statement.openingBalance ?? 0,
              ),
            _Figure(
              accent: BrandAccent.blue,
              icon: Icons.description,
              title: l10n.statementCardBilled,
              paise: statement.totalDebit ?? 0,
            ),
            _Figure(
              accent: BrandAccent.green,
              icon: Icons.arrow_downward,
              title: l10n.statementCardCredited,
              paise: statement.totalCredit ?? 0,
            ),
            _Figure(
              accent: BrandAccent.purple,
              icon: Icons.account_balance_wallet,
              title: l10n.statementClosing,
              paise: statement.closingBalance ?? 0,
            ),
          ],
        ),
        DashboardSectionTitle(l10n.statementTitle),
        if (entries.isEmpty)
          Padding(padding: const EdgeInsets.symmetric(vertical: 16), child: Text(l10n.statementEmpty))
        else
          for (final e in entries)
            DashboardRow(
              icon: (e.credit ?? 0) > 0 ? Icons.arrow_downward : Icons.description,
              accent: (e.credit ?? 0) > 0 ? BrandAccent.green : BrandAccent.blue,
              title: [statementTypeLabel(l10n, e.type), ?e.number].join(' · '),
              subtitle: [
                if (LocalDate.tryParse(e.date) case final date?) date.format(locale),
                l10n.statementBalance(Money.format(e.balance ?? 0, locale: money)),
              ].join(' · '),
              trailing: (e.credit ?? 0) > 0
                  ? MoneyText(-(e.credit ?? 0), style: TextStyle(color: BrandAccent.green.of(context)))
                  : MoneyText(e.debit ?? 0),
              onTap: () => onOpen(e),
            ),
        const SizedBox(height: 8),
        DetailPanel(
          children: [DetailRow(l10n.statementClosing, MoneyText(statement.closingBalance ?? 0, style: bold))],
        ),
      ],
    );
  }
}

/// A figure of the statement on a card.
class _Figure extends StatelessWidget {
  const _Figure({required this.accent, required this.icon, required this.title, required this.paise});

  final BrandAccent accent;
  final IconData icon;
  final String title;
  final int paise;

  @override
  Widget build(BuildContext context) => StatCard(
    accent: accent,
    icon: icon,
    title: title,
    value: AsyncValue.data(Money.format(paise, locale: Localizations.localeOf(context).languageCode)),
    footer: StatFooter.none,
    onTap: null,
    onRetry: () {},
  );
}
