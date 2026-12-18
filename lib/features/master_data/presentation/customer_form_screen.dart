import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/create_customer_request.dart';
import '../../../core/api/generated/models/customer_detail.dart';
import '../../../core/api/generated/models/customer_opening_balance_request.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/design.dart';
import '../../orders/presentation/product_lines.dart';
import '../data/master_data_repository.dart';
import '../data/units.dart';
import 'common.dart';

/// Payment terms the backend accepts, in days.
const maxPaymentTermsDays = 365;

/// Adds a customer, or edits one ([existing]).
///
/// Credit limit and payment terms appear only to members who may see
/// receivables (`CUSTOMER_RECEIVABLES_READ`). A new customer's opening
/// balance needs `INVOICE_MANAGE`. Pops with the saved [CustomerDetail].
class CustomerFormScreen extends ConsumerStatefulWidget {
  const CustomerFormScreen({super.key, this.existing, this.initialName});

  final CustomerDetail? existing;

  /// For a new one: the name to start from (e.g. what a voice command heard).
  final String? initialName;

  @override
  ConsumerState<CustomerFormScreen> createState() => _CustomerFormScreenState();
}

class _CustomerFormScreenState extends ConsumerState<CustomerFormScreen> {
  final _form = GlobalKey<FormState>();
  late final _username = TextEditingController(text: widget.existing?.username);
  late final _name = TextEditingController(text: widget.existing?.name ?? widget.initialName);
  late final _contact = TextEditingController(text: widget.existing?.contactPerson);
  late final _phone = TextEditingController(text: widget.existing?.phone);
  late final _address = TextEditingController(text: widget.existing?.address);
  late final _creditLimit = TextEditingController(
    text: widget.existing?.credit?.creditLimit == null ? '' : Money.toInputText(widget.existing!.credit!.creditLimit!),
  );
  late final _terms = TextEditingController(text: widget.existing?.credit?.paymentTermsDays?.toString());
  final _opening = TextEditingController();
  late LocalDate _openingDate = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
  final _key = CommandKey();
  bool _busy = false;
  Map<String, String> _fieldErrors = const {};
  String? _error;

  bool get _editing => widget.existing != null;

  @override
  void dispose() {
    for (final c in [_username, _name, _contact, _phone, _address, _creditLimit, _terms, _opening]) {
      c.dispose();
    }
    super.dispose();
  }

  String? _optional(TextEditingController c) => c.text.trim().isEmpty ? null : c.text.trim();
  int? _rupees(TextEditingController c) => c.text.trim().isEmpty ? null : Money.tryParseRupees(c.text);

  Future<void> _pickOpeningDate() async {
    final today = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(_openingDate.year, _openingDate.month, _openingDate.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(today.year, today.month, today.day),
    );
    if (picked != null) setState(() => _openingDate = LocalDate.fromDateTime(picked));
  }

  Future<void> _save({required bool showCredit, required bool showOpening}) async {
    setState(() {
      _fieldErrors = const {};
      _error = null;
    });
    if (!_form.currentState!.validate()) return;
    final repository = ref.read(masterDataRepositoryProvider);
    final terms = _terms.text.trim().isEmpty ? null : int.parse(_terms.text.trim());
    setState(() => _busy = true);
    try {
      final CustomerDetail saved;
      final existing = widget.existing;
      if (existing == null) {
        final opening = showOpening ? _rupees(_opening) : null;
        saved = await repository.createCustomer(
          CreateCustomerRequest(
            username: _username.text.trim(),
            name: _name.text.trim(),
            contactPerson: _optional(_contact),
            phone: _optional(_phone),
            address: _optional(_address),
            creditLimit: showCredit ? _rupees(_creditLimit) : null,
            paymentTermsDays: showCredit ? terms : null,
            openingBalance: opening == null || opening == 0
                ? null
                : CustomerOpeningBalanceRequest(amount: opening, asOfDate: _openingDate.toWire()),
          ),
          _key,
        );
      } else {
        final changes = patchOf(
          {
            'username': existing.username,
            'name': existing.name,
            'contactPerson': existing.contactPerson,
            'phone': existing.phone,
            'address': existing.address,
            if (showCredit) ...{
              'creditLimit': existing.credit?.creditLimit,
              'paymentTermsDays': existing.credit?.paymentTermsDays,
            },
          },
          {
            'username': _username.text.trim(),
            'name': _name.text.trim(),
            'contactPerson': _optional(_contact),
            'phone': _optional(_phone),
            'address': _optional(_address),
            if (showCredit) ...{
              'creditLimit': _rupees(_creditLimit),
              // Payment terms are never cleared: blank keeps them as they are.
              'paymentTermsDays': terms ?? existing.credit?.paymentTermsDays,
            },
          },
        );
        saved = changes.isEmpty ? existing : await repository.updateCustomer(existing, changes, _key);
      }
      if (mounted) Navigator.of(context).pop(saved);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      setState(() {
        _fieldErrors = failure.fieldMessages;
        _error = failure.fieldErrors.isEmpty ? errorText(context.l10n, failure) : null;
      });
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  InputDecoration _decoration(String label, String field, {String? helper, String? prefix}) => InputDecoration(
    labelText: label,
    helperText: helper,
    helperMaxLines: 3,
    prefixText: prefix,
    errorText: _fieldErrors[field],
    errorMaxLines: 3,
  );

  String? _amountValidator(String? v) {
    final l10n = context.l10n;
    return (v?.trim().isEmpty ?? true) || Money.tryParseRupees(v!) != null ? null : l10n.mdAmountInvalid;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final showCredit = holds(ref, 'CUSTOMER_RECEIVABLES_READ');
    final showOpening = !_editing && holds(ref, 'INVOICE_MANAGE');
    final locale = Localizations.localeOf(context).toLanguageTag();
    const rupee = '₹ '; // l10n-ignore
    final error = _error;
    return FormPage(
      error: error,
      title: _editing ? l10n.customerEdit : l10n.customerAdd,
      submit: BusyButton(
        busy: _busy,
        onPressed: () => _save(showCredit: showCredit, showOpening: showOpening),
        label: l10n.commonSave,
      ),
      body: Form(
        key: _form,
        child: ListView(
          padding: designPagePadding,
          children: [
            FormSection(
              children: [
                TextFormField(
                  controller: _username,
                  enabled: !_busy,
                  maxLength: 40,
                  autocorrect: false,
                  decoration: _decoration(l10n.customerUsername, 'username', helper: l10n.customerUsernameHelp),
                  validator: (v) => usernamePattern.hasMatch(v?.trim() ?? '') ? null : l10n.customerUsernameInvalid,
                ),
                TextFormField(
                  controller: _name,
                  enabled: !_busy,
                  maxLength: 200,
                  textCapitalization: TextCapitalization.words,
                  decoration: _decoration(l10n.customerName, 'name'),
                  validator: (v) => (v?.trim().isEmpty ?? true) ? l10n.mdRequired : null,
                ),
                TextFormField(
                  controller: _contact,
                  enabled: !_busy,
                  maxLength: 120,
                  textCapitalization: TextCapitalization.words,
                  decoration: _decoration(l10n.customerContactPerson, 'contactPerson'),
                ),
                TextFormField(
                  controller: _phone,
                  enabled: !_busy,
                  maxLength: 20,
                  keyboardType: TextInputType.phone,
                  decoration: _decoration(l10n.customerPhone, 'phone'),
                  validator: (v) => (v?.trim().isEmpty ?? true) || phonePattern.hasMatch(v!.trim())
                      ? null
                      : l10n.customerPhoneInvalid,
                ),
                TextFormField(
                  controller: _address,
                  enabled: !_busy,
                  maxLength: 500,
                  minLines: 2,
                  maxLines: 4,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: _decoration(l10n.customerAddress, 'address'),
                ),
              ],
            ),
            if (showCredit)
              FormSection(
                title: l10n.customerCredit,
                children: [
                  TextFormField(
                    controller: _creditLimit,
                    enabled: !_busy,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: _decoration(
                      l10n.customerCreditLimit,
                      'creditLimit',
                      helper: l10n.customerCreditLimitHelp,
                      prefix: rupee,
                    ),
                    validator: _amountValidator,
                  ),
                  TextFormField(
                    controller: _terms,
                    enabled: !_busy,
                    keyboardType: TextInputType.number,
                    inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(3)],
                    decoration: _decoration(
                      l10n.customerPaymentTerms,
                      'paymentTermsDays',
                      helper: l10n.customerPaymentTermsHelp,
                    ),
                    validator: (v) {
                      final days = int.tryParse(v?.trim() ?? '');
                      if (v == null || v.trim().isEmpty) return null;
                      return days == null || days > maxPaymentTermsDays ? l10n.customerPaymentTermsInvalid : null;
                    },
                  ),
                ],
              ),
            if (showOpening)
              FormSection(
                title: l10n.customerOpeningBalance,
                children: [
                  TextFormField(
                    controller: _opening,
                    enabled: !_busy,
                    keyboardType: const TextInputType.numberWithOptions(decimal: true),
                    decoration: _decoration(
                      l10n.customerOpeningAmount,
                      'openingBalance.amount',
                      helper: l10n.customerOpeningHelp,
                      prefix: rupee,
                    ),
                    validator: _amountValidator,
                  ),
                  DateField(
                    label: l10n.customerOpeningAsOf,
                    value: _openingDate.format(locale),
                    onTap: _busy ? null : _pickOpeningDate,
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

/// Records what an existing customer already owed before receivables were
/// kept here. Returns true once saved.
Future<bool?> showOpeningBalanceDialog(BuildContext context, String customerId) =>
    showDialog<bool>(context: context, builder: (_) => _OpeningBalanceDialog(customerId));

class _OpeningBalanceDialog extends ConsumerStatefulWidget {
  const _OpeningBalanceDialog(this.customerId);

  final String customerId;

  @override
  ConsumerState<_OpeningBalanceDialog> createState() => _OpeningBalanceDialogState();
}

class _OpeningBalanceDialogState extends ConsumerState<_OpeningBalanceDialog> {
  final _amount = TextEditingController();
  late LocalDate _date = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _amount.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final today = LocalDate.fromDateTime(ref.read(clockProvider)().toLocal());
    final picked = await showDatePicker(
      context: context,
      initialDate: DateTime(_date.year, _date.month, _date.day),
      firstDate: DateTime(2000),
      lastDate: DateTime(today.year, today.month, today.day),
    );
    if (picked != null) setState(() => _date = LocalDate.fromDateTime(picked));
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final paise = Money.tryParseRupees(_amount.text);
    if (paise == null || paise <= 0) {
      setState(() => _error = l10n.mdAmountInvalid);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(masterDataRepositoryProvider).addOpeningBalance(widget.customerId, paise, _date, _key);
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (mounted) setState(() => _error = errorText(l10n, error, field: 'amount'));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    return AlertDialog(
      title: Text(l10n.customerOpeningBalance),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          TextField(
            controller: _amount,
            autofocus: true,
            enabled: !_busy,
            keyboardType: const TextInputType.numberWithOptions(decimal: true),
            decoration: InputDecoration(
              labelText: l10n.customerOpeningAmount,
              prefixText: '₹ ', // l10n-ignore
              helperText: l10n.customerOpeningHelp,
              helperMaxLines: 3,
              errorText: _error,
              errorMaxLines: 4,
            ),
          ),
          ListTile(
            contentPadding: EdgeInsets.zero,
            leading: const Icon(Icons.event),
            title: Text(l10n.customerOpeningAsOf),
            subtitle: Text(_date.format(locale)),
            onTap: _busy ? null : _pickDate,
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(), child: Text(l10n.commonCancel)),
        FilledButton(
          onPressed: _busy ? null : _save,
          child: _busy
              ? const SizedBox.square(dimension: 18, child: CircularProgressIndicator(strokeWidth: 2))
              : Text(l10n.commonSave),
        ),
      ],
    );
  }
}
