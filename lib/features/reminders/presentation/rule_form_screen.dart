import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/reminder_rule_request.dart';
import '../../../core/api/generated/models/rule_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/design.dart';
import '../../master_data/presentation/common.dart';
import '../data/reminders_repository.dart';
import 'reminder_texts.dart';

/// Days from the due date as typed ("-3, 0, 7"): distinct and sorted, or
/// null when one is not a whole number in range or there are none or too many.
List<int>? parseOffsets(String input) {
  final parts = input.replaceAll('−', '-').split(RegExp(r'[,\s]+')).where((p) => p.isNotEmpty).toList();
  final days = <int>{};
  for (final part in parts) {
    final day = int.tryParse(part.startsWith('+') ? part.substring(1) : part);
    if (day == null || day < ReminderLimits.offsetMin || day > ReminderLimits.offsetMax) return null;
    days.add(day);
  }
  if (days.isEmpty || days.length > ReminderLimits.offsetsMax) return null;
  return days.toList()..sort();
}

/// Adds a reminder rule, or edits one ([existing]) last read at its version.
/// Pops with the saved [RuleView].
class RuleFormScreen extends ConsumerStatefulWidget {
  const RuleFormScreen({super.key, this.existing});

  final RuleView? existing;

  @override
  ConsumerState<RuleFormScreen> createState() => _RuleFormScreenState();
}

class _RuleFormScreenState extends ConsumerState<RuleFormScreen> {
  final _form = GlobalKey<FormState>();
  late final _name = TextEditingController(text: widget.existing?.name);
  late final _offsets = TextEditingController(text: widget.existing?.offsets?.join(', '));
  late final _template = TextEditingController(text: widget.existing?.templateId);
  late final _minAmount = TextEditingController(
    text: (widget.existing?.minAmount ?? 1) > 1 ? Money.toInputText(widget.existing!.minAmount!) : '',
  );
  late bool _active = widget.existing?.active ?? true;
  final _key = CommandKey();
  bool _busy = false;
  Map<String, String> _fieldErrors = const {};
  String? _error;

  bool get _editing => widget.existing != null;

  @override
  void initState() {
    super.initState();
    _offsets.addListener(() => setState(() {}));
  }

  @override
  void dispose() {
    for (final c in [_name, _offsets, _template, _minAmount]) {
      c.dispose();
    }
    super.dispose();
  }

  Future<void> _save() async {
    setState(() {
      _fieldErrors = const {};
      _error = null;
    });
    if (!_form.currentState!.validate()) return;
    final repository = ref.read(remindersRepositoryProvider);
    final name = _name.text.trim();
    final offsets = parseOffsets(_offsets.text)!;
    final templateId = _template.text.trim();
    // Blank: any amount still owed (the backend's 1 paisa).
    final minAmount = _minAmount.text.trim().isEmpty ? 1 : Money.tryParseRupees(_minAmount.text)!;
    setState(() => _busy = true);
    try {
      final existing = widget.existing;
      final saved = existing == null
          ? await repository.createRule(
              ReminderRuleRequest(
                name: name,
                offsets: offsets,
                templateId: templateId,
                minAmount: minAmount,
                active: _active,
              ),
              _key,
            )
          : await repository.updateRule(
              existing,
              name: name,
              offsets: offsets,
              templateId: templateId,
              minAmount: minAmount,
              active: _active,
              key: _key,
            );
      if (!mounted) return;
      ScaffoldMessenger.of(context)
        ..hideCurrentSnackBar()
        ..showSnackBar(SnackBar(content: Text(context.l10n.reminderRuleSaved)));
      Navigator.of(context).pop(saved);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      final failure = AppFailure.from(error);
      // Someone else saved it first: the list shows their version on return.
      if (failure.code == ErrorCodes.versionConflict) ref.invalidate(reminderRulesProvider);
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
    helperMaxLines: 4,
    prefixText: prefix,
    errorText: _fieldErrors[field],
    errorMaxLines: 3,
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final preview = parseOffsets(_offsets.text);
    const rupee = '₹ '; // l10n-ignore
    return FormPage(
      title: _editing ? l10n.reminderRuleEdit : l10n.reminderRuleNew,
      error: _error,
      submit: BusyButton(busy: _busy, onPressed: _save, label: l10n.commonSave),
      body: Form(
        key: _form,
        child: ListView(
          padding: designPagePadding,
          children: [
            FormSection(
              children: [
                TextFormField(
                  controller: _name,
                  enabled: !_busy,
                  maxLength: ReminderLimits.nameMax,
                  textCapitalization: TextCapitalization.sentences,
                  decoration: _decoration(l10n.reminderRuleName, 'name'),
                  validator: (v) => (v?.trim().isEmpty ?? true) ? l10n.mdRequired : null,
                ),
                TextFormField(
                  controller: _offsets,
                  enabled: !_busy,
                  keyboardType: const TextInputType.numberWithOptions(signed: true),
                  decoration: _decoration(
                    l10n.reminderRuleOffsets,
                    'offsets',
                    helper: preview == null ? l10n.reminderRuleOffsetsHelp : offsetsLabel(l10n, preview),
                  ),
                  validator: (v) => parseOffsets(v ?? '') == null ? l10n.reminderRuleOffsetsInvalid : null,
                ),
              ],
            ),
            FormSection(
              children: [
                TextFormField(
                  controller: _template,
                  enabled: !_busy,
                  maxLength: ReminderLimits.templateIdMax,
                  autocorrect: false,
                  decoration: _decoration(
                    l10n.reminderRuleTemplate,
                    'templateId',
                    helper: l10n.reminderRuleTemplateHelp,
                  ),
                  validator: (v) =>
                      ReminderLimits.templateId.hasMatch(v?.trim() ?? '') ? null : l10n.reminderRuleTemplateInvalid,
                ),
                TextFormField(
                  controller: _minAmount,
                  enabled: !_busy,
                  keyboardType: const TextInputType.numberWithOptions(decimal: true),
                  decoration: _decoration(
                    l10n.reminderRuleMinAmount,
                    'minAmount',
                    helper: l10n.reminderRuleMinAmountHelp,
                    prefix: rupee,
                  ),
                  validator: (v) {
                    if (v?.trim().isEmpty ?? true) return null;
                    final paise = Money.tryParseRupees(v!);
                    return paise == null || paise < 1 ? l10n.mdAmountInvalid : null;
                  },
                ),
              ],
            ),
            FormSection(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: Text(l10n.reminderRuleActive),
                  value: _active,
                  onChanged: _busy ? null : (v) => setState(() => _active = v),
                ),
                Text(l10n.reminderRuleSendsAs, style: theme.textTheme.bodySmall),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
