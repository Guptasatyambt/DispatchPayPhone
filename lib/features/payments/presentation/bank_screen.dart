import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/bank_account_view.dart';
import '../../../core/api/generated/models/bank_credit_view.dart';
import '../../../core/api/generated/models/created_import.dart';
import '../../../core/api/generated/models/import_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/data/audit_repository.dart';
import '../../audit/presentation/audit_texts.dart';
import '../../audit/presentation/audit_timeline.dart';
import '../../imports/data/import_repository.dart';
import '../../imports/data/import_types.dart';
import '../../imports/presentation/import_detail_screen.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/customers_screen.dart';
import '../../reports/data/reports_repository.dart';
import '../data/payments_repository.dart';
import 'claims_screen.dart';
import 'money_summary.dart';
import 'payment_form.dart';
import 'payment_texts.dart';
import 'payments_dashboard.dart';

/// Money that reached the business's bank accounts, from imported
/// statements. Credits needing review come first; unassigned ones wait for a
/// customer. Accounts and statement imports open from the top.
class BankScreen extends ConsumerStatefulWidget {
  const BankScreen({super.key});

  @override
  ConsumerState<BankScreen> createState() => _BankScreenState();
}

class _BankScreenState extends ConsumerState<BankScreen> {
  String? _status = BankCreditStatus.needsReview;
  int _generation = 0;

  Future<void> _open(String id) async {
    await pushPage<void>(context, BankCreditDetailScreen(creditId: id));
    ref.invalidate(unmatchedReportProvider(null));
    if (mounted) setState(() => _generation++);
  }

  Future<void> _accounts() async {
    await pushPage<void>(context, const BankAccountsScreen());
    if (mounted) setState(() => _generation++);
  }

  Future<void> _import() async {
    await pushPage<void>(context, const StatementImportScreen());
    ref.invalidate(unmatchedReportProvider(null));
    if (mounted) setState(() => _generation++);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(paymentsRepositoryProvider);
    final status = _status;
    final canImport = holds(ref, 'STATEMENT_IMPORT') && holds(ref, 'IMPORT_MANAGE');
    return DesignScaffold(
      body: PagedListView<BankCreditView>(
        key: ValueKey((status, _generation)),
        loader: (next) => repository.bankCredits(next, status: status),
        emptyMessage: l10n.bankCreditsEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: l10n.featureBank,
          subtitle: l10n.bankListSubtitle,
          showPeriod: false,
          summary: moneySummaryCards(ref, MoneyCards.bank),
          actions: ActionTiles(
            actions: [
              DashboardAction(
                icon: Icons.account_balance_outlined,
                label: l10n.bankAccounts,
                accent: BrandAccent.navy,
                onTap: _accounts,
              ),
              if (canImport)
                DashboardAction(
                  icon: Icons.upload_file,
                  label: l10n.bankImportStatement,
                  accent: BrandAccent.green,
                  onTap: _import,
                ),
            ],
          ),
          filters: FilterBar(
            pills: FilterPills<String?>(
              options: statusOptions(
                BankCreditStatus.all,
                (s) => bankCreditState(l10n, s),
                allLabel: l10n.stockAllTypes,
                allFirst: false,
              ),
              selected: status,
              onSelected: (s) => setState(() => _status = s),
            ),
          ),
        ),
        itemBuilder: (context, credit) => BankCreditTile(credit: credit, onTap: () => _open(credit.id!)),
      ),
    );
  }
}

/// A bank credit in a list: customer (or the bank's description), day,
/// reference and account, amount and status.
class BankCreditTile extends StatelessWidget {
  const BankCreditTile({super.key, required this.credit, this.onTap});

  final BankCreditView credit;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = bankCreditState(l10n, credit.status?.json);
    final (accent, icon) = paymentSourceStyle(PaymentSource.bankCredit);
    return DashboardRow(
      icon: icon,
      accent: accent,
      solidBadge: credit.customer != null,
      title: credit.customer?.name ?? credit.description ?? credit.number ?? '',
      subtitle: [
        LocalDate.tryParse(credit.txnDate)?.format(locale),
        credit.reference,
        if (credit.bankAccount case final a?) accountLabel(l10n, a.name, a.accountLast4),
      ].nonNulls.join(' · '),
      badge: StatusChip(label: state, tone: tone),
      trailing: RowAmount(credit.amount ?? 0),
      onTap: onTap,
    );
  }
}

/// The business's bank accounts. The owner adds them and archives ones no
/// longer used; old credits keep naming archived accounts.
class BankAccountsScreen extends ConsumerStatefulWidget {
  const BankAccountsScreen({super.key});

  @override
  ConsumerState<BankAccountsScreen> createState() => _BankAccountsScreenState();
}

class _BankAccountsScreenState extends ConsumerState<BankAccountsScreen> {
  final _key = CommandKey();
  bool _busy = false;

  Future<void> _add() async {
    final added = await showDialog<bool>(context: context, builder: (_) => const _AddAccountDialog());
    if (added ?? false) ref.invalidate(allBankAccountsProvider);
  }

  Future<void> _archive(BankAccountView account) async {
    final l10n = context.l10n;
    final confirmed = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.bankArchiveTitle),
        content: Text(l10n.bankArchiveBody(accountLabel(l10n, account.name, account.accountLast4))),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.bankArchive)),
        ],
      ),
    );
    if (confirmed != true || !mounted) return;
    setState(() => _busy = true);
    await runCommand(
      context,
      _key,
      () => ref.read(paymentsRepositoryProvider).archiveBankAccount(account, _key),
      done: l10n.bankArchived,
    );
    if (!mounted) return;
    setState(() => _busy = false);
    ref
      ..invalidate(allBankAccountsProvider)
      ..invalidate(bankAccountsProvider);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final isOwner = ref.watch(businessAccessProvider).value?.isOwner ?? false;
    final accounts = ref.watch(allBankAccountsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.bankAccounts)),
      body: switch (accounts) {
        AsyncValue(:final value?) when value.isEmpty => EmptyView(
          message: isOwner ? l10n.bankAccountsEmptyOwner : l10n.bankAccountsEmpty,
          icon: Icons.account_balance_outlined,
        ),
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(allBankAccountsProvider.future),
          child: ListView(
            padding: designListPadding,
            children: [
              for (final a in value)
                DashboardRow(
                  icon: Icons.account_balance_outlined,
                  accent: a.archived ?? false ? BrandAccent.navy : BrandAccent.blue,
                  title: accountLabel(l10n, a.name, a.accountLast4),
                  subtitle: [a.bankName, if (a.archived ?? false) l10n.bankArchivedLabel].nonNulls.join(' · '),
                  trailing: isOwner && !(a.archived ?? false)
                      ? IconButton(
                          tooltip: l10n.bankArchive,
                          icon: const Icon(Icons.archive_outlined),
                          onPressed: _busy ? null : () => _archive(a),
                        )
                      : null,
                ),
            ],
          ),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(allBankAccountsProvider)),
        _ => const LoadingView(),
      },
      floatingActionButton: isOwner
          ? FloatingActionButton.extended(onPressed: _add, icon: const Icon(Icons.add), label: Text(l10n.bankAdd))
          : null,
    );
  }
}

class _AddAccountDialog extends ConsumerStatefulWidget {
  const _AddAccountDialog();

  @override
  ConsumerState<_AddAccountDialog> createState() => _AddAccountDialogState();
}

class _AddAccountDialogState extends ConsumerState<_AddAccountDialog> {
  final _name = TextEditingController();
  final _bank = TextEditingController();
  final _last4 = TextEditingController();
  final _key = CommandKey();
  bool _busy = false;
  String? _error;
  String? _nameError;
  String? _last4Error;

  @override
  void dispose() {
    _name.dispose();
    _bank.dispose();
    _last4.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    final last4 = _last4.text.trim();
    setState(() {
      _error = null;
      _nameError = _name.text.trim().isEmpty ? l10n.bankNameRequired : null;
      _last4Error = last4.isEmpty || RegExp(r'^\d{4}$').hasMatch(last4) ? null : l10n.bankLast4Invalid;
    });
    if (_nameError != null || _last4Error != null) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(paymentsRepositoryProvider)
          .addBankAccount(name: _name.text, bankName: _bank.text, last4: last4, key: _key);
      _key.reset();
      ref.invalidate(bankAccountsProvider);
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = errorText(l10n, error);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.bankAdd),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _name,
              enabled: !_busy,
              autofocus: true,
              maxLength: 100,
              decoration: InputDecoration(labelText: l10n.bankAccountName, errorText: _nameError),
            ),
            TextField(
              controller: _bank,
              enabled: !_busy,
              maxLength: 100,
              decoration: InputDecoration(labelText: l10n.chequeBank),
            ),
            TextField(
              controller: _last4,
              enabled: !_busy,
              maxLength: 4,
              keyboardType: TextInputType.number,
              inputFormatters: [FilteringTextInputFormatter.digitsOnly],
              decoration: InputDecoration(labelText: l10n.bankLast4, errorText: _last4Error),
            ),
            if (_error != null) Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
        FilledButton(onPressed: _busy ? null : _submit, child: Text(l10n.bankAdd)),
      ],
    );
  }
}

enum _Step { creating, uploading, validating }

/// Imports one account's bank statement: the file is uploaded and checked
/// like any import, then its credits wait here for review or a customer.
class StatementImportScreen extends ConsumerStatefulWidget {
  const StatementImportScreen({super.key});

  @override
  ConsumerState<StatementImportScreen> createState() => _StatementImportScreenState();
}

class _StatementImportScreenState extends ConsumerState<StatementImportScreen> {
  String? _accountId;
  PickedCsv? _file;
  String? _fileError;
  _Step? _step;
  String? _error;

  CommandKey _createKey = CommandKey();
  CommandKey _validateKey = CommandKey();
  CreatedImport? _created;
  bool _uploaded = false;

  bool get _busy => _step != null;

  void _restart() {
    _createKey = CommandKey();
    _validateKey = CommandKey();
    _created = null;
    _uploaded = false;
    _error = null;
  }

  Future<void> _pickFile() async {
    final l10n = context.l10n;
    final picked = await ref.read(csvPickerProvider)();
    if (picked == null || !mounted) return;
    setState(() {
      _restart();
      _file = null;
      if (!picked.name.toLowerCase().endsWith('.csv')) {
        _fileError = l10n.importFileNotCsv;
      } else if (picked.bytes.isEmpty) {
        _fileError = l10n.importFileEmpty;
      } else if (picked.bytes.length > ImportLimits.maxBytes) {
        _fileError = l10n.importFileTooLarge;
      } else {
        _fileError = null;
        _file = picked;
      }
    });
  }

  Future<void> _start() async {
    final accountId = _accountId;
    final file = _file;
    if (accountId == null || file == null) return;
    final payments = ref.read(paymentsRepositoryProvider);
    final imports = ref.read(importRepositoryProvider);
    setState(() => _error = null);
    try {
      final expiresAt = _created?.upload?.expiresAt;
      if (!_uploaded && expiresAt != null && !expiresAt.isAfter(ref.read(clockProvider)())) _restart();
      if (_created == null) {
        setState(() => _step = _Step.creating);
        _created = await payments.startStatementImport(accountId, file, _createKey);
        await ref.read(importHistoryProvider.notifier).add(_created!, ImportType.bankStatement);
      }
      if (!_uploaded) {
        setState(() => _step = _Step.uploading);
        await imports.upload(_created!.upload!, file.bytes);
        _uploaded = true;
      }
      setState(() => _step = _Step.validating);
      await imports.validate(_created!.id!, _validateKey);
      if (!mounted) return;
      await Navigator.of(
        context,
      ).pushReplacement(MaterialPageRoute<void>(builder: (_) => statementImportDetail(_created!.id!)));
    } on Object catch (error) {
      if (!outcomeUnknown(error)) {
        if (_created == null) _createKey.reset();
        if (_uploaded) _validateKey.reset();
      }
      if (mounted) setState(() => _error = errorText(context.l10n, error));
    } finally {
      if (mounted) setState(() => _step = null);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final accounts = ref.watch(bankAccountsProvider);
    final file = _file;
    final fileError = _fileError;
    final error = _error;
    final step = _step;
    return FormPage(
      error: error,
      title: l10n.bankImportStatement,
      submit: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          BusyButton(
            busy: _busy,
            onPressed: _accountId == null || file == null ? null : _start,
            label: error == null ? l10n.importUploadAndCheck : l10n.importTryAgain,
          ),
          const SizedBox(height: 6),
          Text(l10n.importNothingSavedYet, style: theme.textTheme.bodySmall, textAlign: TextAlign.center),
        ],
      ),
      children: [
        InfoBanner(text: l10n.bankImportHelp, inset: false),
        FormSection(
          children: [
            switch (accounts) {
              AsyncValue(:final value?) when value.isEmpty => Text(l10n.bankImportNoAccount),
              AsyncValue(:final value?) => DropdownButtonFormField<String>(
                initialValue: _accountId,
                decoration: InputDecoration(labelText: l10n.bankAccount),
                items: [
                  for (final a in value)
                    DropdownMenuItem(value: a.id, child: Text(accountLabel(l10n, a.name, a.accountLast4))),
                ],
                onChanged: _busy
                    ? null
                    : (id) => setState(() {
                        _accountId = id;
                        _restart();
                      }),
              ),
              AsyncError(:final error) => ErrorView(error: error, onRetry: () => ref.invalidate(bankAccountsProvider)),
              _ => const LinearProgressIndicator(),
            },
            FileChooser(
              name: file?.name,
              error: fileError,
              label: file == null ? l10n.importChooseFile : l10n.importChangeFile,
              onPressed: _busy ? null : _pickFile,
            ),
          ],
        ),
        if (step != null)
          FormSection(
            children: [
              const LinearProgressIndicator(),
              Text(switch (step) {
                _Step.creating => l10n.importStepCreating,
                _Step.uploading => l10n.importStepUploading,
                _Step.validating => l10n.importStepValidating,
              }),
            ],
          ),
      ],
    );
  }
}

/// The import screen for a statement: starting again picks another
/// statement, and once imported it says what the statement brought.
Widget statementImportDetail(String importId) => ImportDetailScreen(
  importId: importId,
  type: ImportType.bankStatement,
  restart: () => const StatementImportScreen(),
  committed: (ImportView view) => _StatementResult(importId: importId),
);

class _StatementResult extends ConsumerWidget {
  const _StatementResult({required this.importId});

  final String importId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    return FutureBuilder(
      future: ref.read(paymentsRepositoryProvider).statementImport(importId),
      builder: (context, snapshot) {
        final view = snapshot.data;
        if (view == null) return const SizedBox.shrink();
        final result = view.result;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const SizedBox(height: 8),
            DetailRow(l10n.bankResultCredits, Text('${result?.credits ?? 0}')),
            DetailRow(l10n.bankResultNeedsReview, Text('${result?.needsReview ?? 0}')),
            DetailRow(l10n.bankResultCheques, Text('${result?.linkedToCheques ?? 0}')),
            DetailRow(l10n.bankResultDebits, Text('${result?.debits ?? 0}')),
            if ((view.skippedRows ?? 0) > 0) DetailRow(l10n.bankResultSkipped, Text('${view.skippedRows}')),
          ],
        );
      },
    );
  }
}

/// One bank credit: where it came from and whom it was given to. Members
/// with `STATEMENT_IMPORT` settle a credit needing review; those with
/// `ALLOCATION_MANAGE` give an unassigned credit to a customer, or take an
/// assigned one back.
class BankCreditDetailScreen extends ConsumerStatefulWidget {
  const BankCreditDetailScreen({super.key, required this.creditId});

  final String creditId;

  @override
  ConsumerState<BankCreditDetailScreen> createState() => _BankCreditDetailScreenState();
}

class _BankCreditDetailScreenState extends ConsumerState<BankCreditDetailScreen> {
  final _key = CommandKey();
  bool _busy = false;

  void _reload() => ref.invalidate(bankCreditProvider(widget.creditId));

  Future<void> _run(Future<Object?> Function() action, String done) async {
    setState(() => _busy = true);
    await runCommand(context, _key, action, done: done);
    if (!mounted) return;
    setState(() => _busy = false);
    _reload();
  }

  Future<void> _confirm(BankCreditView credit) async {
    final l10n = context.l10n;
    final note = await showReasonDialog(
      context,
      title: l10n.bankConfirmTitle,
      body: l10n.bankConfirmBody,
      action: l10n.bankConfirm,
      fieldLabel: l10n.stockNote,
      required: false,
    );
    if (note == null || !mounted) return;
    await _run(() => ref.read(paymentsRepositoryProvider).confirmCredit(credit, note, _key), l10n.bankConfirmed);
  }

  Future<void> _duplicate(BankCreditView credit) async {
    final l10n = context.l10n;
    final original = await showModalBottomSheet<BankCreditView>(
      context: context,
      isScrollControlled: true,
      useSafeArea: true,
      builder: (_) => _CreditPicker(exclude: credit.id, bankAccountId: credit.bankAccount?.id),
    );
    if (original == null || !mounted) return;
    await _run(
      () => ref.read(paymentsRepositoryProvider).markDuplicate(credit, original.id!, null, _key),
      l10n.bankMarkedDuplicate,
    );
  }

  Future<void> _assign(BankCreditView credit) async {
    final assigned = await pushPage<bool>(context, BankCreditAssignScreen(credit: credit));
    if (assigned ?? false) _reload();
  }

  Future<void> _unassign(BankCreditView credit) async {
    final l10n = context.l10n;
    final reason = await showReasonDialog(
      context,
      title: l10n.bankUnassignTitle,
      body: l10n.bankUnassignBody(credit.customer?.name ?? ''),
      action: l10n.bankUnassign,
      fieldLabel: l10n.payReason,
      destructive: true,
    );
    if (reason == null || !mounted) return;
    await _run(() => ref.read(paymentsRepositoryProvider).unassignCredit(credit, reason, _key), l10n.bankUnassigned);
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final credit = ref.watch(bankCreditProvider(widget.creditId));
    final value = credit.value;
    final status = value?.status?.json;
    final canReview = holds(ref, 'STATEMENT_IMPORT');
    final canAssign = holds(ref, 'ALLOCATION_MANAGE');
    final actions = <Widget>[
      if (canReview && status == BankCreditStatus.needsReview) ...[
        OutlinedButton(onPressed: _busy ? null : () => _duplicate(value!), child: Text(l10n.bankMarkDuplicate)),
        FilledButton(onPressed: _busy ? null : () => _confirm(value!), child: Text(l10n.bankConfirm)),
      ],
      if (canAssign && status == BankCreditStatus.unassigned)
        FilledButton(onPressed: _busy ? null : () => _assign(value!), child: Text(l10n.bankAssign)),
      if (canAssign && status == BankCreditStatus.assigned)
        OutlinedButton(onPressed: _busy ? null : () => _unassign(value!), child: Text(l10n.bankUnassign)),
    ];
    return Scaffold(
      appBar: AppBar(title: Text(value?.number ?? l10n.featureBank)),
      body: switch (credit) {
        AsyncValue(:final value?) => RefreshIndicator(
          onRefresh: () => ref.refresh(bankCreditProvider(widget.creditId).future),
          child: _CreditBody(credit: value),
        ),
        AsyncError(:final error) => ErrorView(error: error, onRetry: _reload),
        _ => const LoadingView(),
      },
      bottomNavigationBar: actions.isEmpty
          ? null
          : SafeArea(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(12, 8, 12, 8),
                child: Wrap(alignment: WrapAlignment.end, spacing: 8, children: actions),
              ),
            ),
    );
  }
}

class _CreditBody extends ConsumerWidget {
  const _CreditBody({required this.credit});

  final BankCreditView credit;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final (state, tone) = bankCreditState(l10n, credit.status?.json);
    final self = ref.watch(businessAccessProvider).value?.membershipId;
    final names = ref.watch(memberNamesProvider).value ?? const {};
    final status = credit.status?.json;
    final (accent, icon) = paymentSourceStyle(PaymentSource.bankCredit);
    final txnDate = LocalDate.tryParse(credit.txnDate)?.format(locale);
    final note = switch (status) {
      BankCreditStatus.needsReview => l10n.bankNeedsReviewNote(credit.reviewReason ?? ''),
      BankCreditStatus.unassigned => l10n.bankUnassignedNote,
      _ => null,
    };
    return ListView(
      padding: designPagePadding,
      children: [
        HeroCard(
          accent: accent,
          icon: icon,
          solidBadge: credit.customer != null,
          title: credit.customer?.name ?? l10n.bankNoCustomer,
          meta: [credit.description, txnDate].nonNulls.join(' · '),
          value: MoneyText(credit.amount ?? 0),
          status: StatusChip(label: state, tone: tone),
        ),
        if (note != null) ...[const SizedBox(height: 8), InfoBanner(text: note, inset: false)],
        DetailSection(
          title: l10n.payDetailsTitle,
          children: [
            if (txnDate != null) DetailRow(l10n.bankTxnDate, Text(txnDate)),
            if (credit.reference != null) DetailRow(l10n.claimReference, SelectableText(credit.reference!)),
            if (credit.bankAccount case final a?)
              DetailRow(l10n.bankAccount, Text(accountLabel(l10n, a.name, a.accountLast4))),
            if (credit.reviewedByMembershipId != null)
              DetailRow(
                l10n.bankReviewedBy,
                Text(memberLabel(l10n, credit.reviewedByMembershipId, self: self, names: names)),
              ),
            if (credit.reviewNote != null) DetailRow(l10n.stockNote, Text(credit.reviewNote!)),
          ],
        ),
        if ((credit.payments ?? const []).isNotEmpty)
          DetailSection(
            title: l10n.bankPaymentsTitle,
            children: [
              for (final p in credit.payments!)
                ListTile(
                  dense: true,
                  leading: const Icon(Icons.payments_outlined),
                  title: Text(p.number ?? ''),
                  subtitle: Text(
                    [
                      LocalDate.tryParse(p.receivedOn)?.format(locale),
                      settlementState(l10n, p.status?.json).$1,
                    ].nonNulls.join(' · '),
                  ),
                  trailing: MoneyText(p.allocatedAmount ?? 0),
                ),
            ],
          ),
        if (credit.id != null) AuditTimeline(resourceId: credit.id!, title: credit.number ?? ''),
      ],
    );
  }
}

/// Picks the credit a reviewed one repeats: same account, newest first.
class _CreditPicker extends ConsumerWidget {
  const _CreditPicker({required this.exclude, required this.bankAccountId});

  final String? exclude;
  final String? bankAccountId;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final repository = ref.read(paymentsRepositoryProvider);
    return Column(
      children: [
        ListTile(title: Text(l10n.bankChooseOriginal, style: Theme.of(context).textTheme.titleMedium)),
        const Divider(height: 1),
        Expanded(
          child: PagedListView<BankCreditView>(
            loader: (next) async {
              final chunk = await repository.bankCredits(next, bankAccountId: bankAccountId);
              return PageChunk([
                for (final c in chunk.items)
                  if (c.id != exclude && c.status?.json != BankCreditStatus.duplicate) c,
              ], next: chunk.next);
            },
            emptyMessage: l10n.bankCreditsEmpty,
            separated: false,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            itemBuilder: (context, credit) =>
                BankCreditTile(credit: credit, onTap: () => Navigator.of(context).pop(credit)),
          ),
        ),
      ],
    );
  }
}

/// Gives an unassigned credit to a customer: optionally the claim it
/// answers, and parts applied to open invoices. Pops true once given.
class BankCreditAssignScreen extends ConsumerStatefulWidget {
  const BankCreditAssignScreen({super.key, required this.credit});

  final BankCreditView credit;

  @override
  ConsumerState<BankCreditAssignScreen> createState() => _BankCreditAssignScreenState();
}

class _BankCreditAssignScreenState extends ConsumerState<BankCreditAssignScreen> {
  String? _customerId;
  String? _customerName;
  String? _claimId;
  String? _claimLabel;
  final _shares = SharesController();
  final _key = CommandKey();
  bool _busy = false;
  String? _error;
  String? _customerError;

  @override
  void dispose() {
    _shares.dispose();
    super.dispose();
  }

  Future<void> _pickCustomer() async {
    final customer = await showCustomerPicker(context);
    if (customer == null || !mounted) return;
    setState(() {
      if (customer.id != _customerId) {
        _claimId = null;
        _claimLabel = null;
        _shares.clear();
      }
      _customerId = customer.id;
      _customerName = customer.name;
      _customerError = null;
    });
  }

  Future<void> _pickClaim() async {
    final claim = await showClaimPicker(
      context,
      customerId: _customerId!,
      methods: {PaymentMethod.upi, PaymentMethod.bankTransfer, PaymentMethod.other},
    );
    if (claim == null || !mounted) return;
    setState(() {
      _claimId = claim.id;
      _claimLabel = claim.number;
    });
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    setState(() {
      _error = null;
      _customerError = _customerId == null ? l10n.orderCustomerRequired : null;
    });
    final shares = _shares.validate(l10n, available: widget.credit.amount ?? 0);
    if (_customerError != null || shares == null) return;
    setState(() => _busy = true);
    try {
      await ref
          .read(paymentsRepositoryProvider)
          .assignCredit(widget.credit, customerId: _customerId!, claimId: _claimId, shares: shares, key: _key);
      _key.reset();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.bankAssigned)));
      Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = errorText(l10n, error);
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final credit = widget.credit;
    final error = _error;
    return FormPage(
      error: error,
      title: l10n.bankAssign,
      submit: BusyButton(busy: _busy, onPressed: _submit, label: l10n.bankAssign),
      children: [
        InfoBanner(
          inset: false,
          text: l10n.bankAssignHelp(
            Money.format(credit.amount ?? 0, locale: locale),
            credit.reference ?? credit.description ?? '',
          ),
        ),
        FormSection(
          children: [
            PickerField(
              label: l10n.orderCustomer,
              text: _customerName ?? l10n.orderChooseCustomer,
              error: _customerError,
              onTap: _busy ? null : _pickCustomer,
            ),
            PickerField(
              label: l10n.paymentAnswersClaim,
              text: _claimLabel ?? l10n.paymentNoClaim,
              onTap: _busy || _customerId == null ? null : _pickClaim,
            ),
          ],
        ),
        if (_customerId != null)
          SharesEditor(controller: _shares, customerId: _customerId, available: credit.amount, enabled: !_busy),
      ],
    );
  }
}
