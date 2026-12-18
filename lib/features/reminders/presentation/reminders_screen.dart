import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/rule_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/money.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../../core/ui/value_text.dart';
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/claims_screen.dart';
import '../data/reminders_repository.dart';
import 'deliveries_screen.dart';
import 'inline_error_tile.dart';
import 'reminder_texts.dart';
import 'rule_form_screen.dart';

/// SMS payment reminders (`REMINDER_MANAGE`): quiet hours, the rules that
/// plan reminders from invoice due dates, and the messages sent. Customers
/// agree to reminders on their own page.
class RemindersScreen extends ConsumerWidget {
  const RemindersScreen({super.key, this.embedded = false});

  final bool embedded;

  Future<void> _openRule(BuildContext context, WidgetRef ref, [RuleView? rule]) async {
    final saved = await pushPage<RuleView>(context, RuleFormScreen(existing: rule));
    if (saved != null) ref.invalidate(reminderRulesProvider);
  }

  Future<void> _editQuietHours(BuildContext context, WidgetRef ref, QuietHours? current) async {
    final saved = await showDialog<bool>(
      context: context,
      builder: (_) => QuietHoursDialog(current: current),
    );
    if (saved == true) ref.invalidate(quietHoursProvider);
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final quiet = ref.watch(quietHoursProvider);
    final rules = ref.watch(reminderRulesProvider);
    final ruleList = rules.value;
    final body = RefreshIndicator(
      onRefresh: () async {
        ref
          ..invalidate(quietHoursProvider)
          ..invalidate(reminderRulesProvider);
      },
      child: ListView(
        padding: designListPadding,
        children: [
          ListPageHeader(
            title: embedded ? l10n.featureReminders : null,
            subtitle: embedded ? l10n.remindersHelp : null,
            showPeriod: false,
            summary: [
              if (ruleList != null) ...[
                CountCard(
                  accent: BrandAccent.green,
                  icon: Icons.notifications_active,
                  title: l10n.remindersCardActive,
                  count: ruleList.where((r) => r.active ?? false).length,
                ),
                CountCard(
                  accent: BrandAccent.navy,
                  icon: Icons.rule,
                  title: l10n.remindersRules,
                  count: ruleList.length,
                ),
              ],
            ],
            actions: ActionTiles(
              actions: [
                DashboardAction(
                  icon: Icons.add_alert,
                  label: l10n.remindersRuleNew,
                  accent: BrandAccent.green,
                  onTap: () => _openRule(context, ref),
                ),
                DashboardAction(
                  icon: Icons.bedtime,
                  label: l10n.remindersQuietHours,
                  accent: BrandAccent.purple,
                  onTap: () => _editQuietHours(context, ref, quiet.value),
                ),
                DashboardAction(
                  icon: Icons.sms,
                  label: l10n.deliveriesTitle,
                  accent: BrandAccent.blue,
                  onTap: () => pushPage<void>(context, const DeliveriesScreen()),
                ),
              ],
            ),
          ),
          if (!embedded) ...[const SizedBox(height: 12), InfoBanner(text: l10n.remindersHelp, inset: false)],
          DashboardSectionTitle(l10n.remindersQuietHours),
          switch (quiet) {
            AsyncData(:final value) => DashboardRow(
              icon: Icons.bedtime,
              accent: BrandAccent.purple,
              title: quietHoursLabel(context, value),
              subtitle: l10n.remindersQuietHelp,
              onTap: () => _editQuietHours(context, ref, value),
            ),
            AsyncError(:final error) => InlineErrorTile(
              error: error,
              onRetry: () => ref.invalidate(quietHoursProvider),
            ),
            _ => const Padding(padding: EdgeInsets.all(16), child: LinearProgressIndicator()),
          },
          DashboardSectionTitle(l10n.remindersRules),
          ...switch (rules) {
            AsyncData(:final value) when value.isEmpty => [
              SurfacePanel(child: Text(l10n.remindersRulesEmpty, style: theme.textTheme.bodySmall)),
            ],
            AsyncData(:final value) => [
              for (final rule in value) _RuleTile(rule: rule, onTap: () => _openRule(context, ref, rule)),
            ],
            AsyncError(:final error) => [
              InlineErrorTile(error: error, onRetry: () => ref.invalidate(reminderRulesProvider)),
            ],
            _ => [const Padding(padding: EdgeInsets.all(16), child: LinearProgressIndicator())],
          },
          DashboardSectionTitle(l10n.deliveriesTitle),
          DashboardRow(
            icon: Icons.sms,
            accent: BrandAccent.blue,
            title: l10n.deliveriesTitle,
            subtitle: l10n.deliveriesHelp,
            onTap: () => pushPage<void>(context, const DeliveriesScreen()),
          ),
        ],
      ),
    );
    if (embedded) return body;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.featureReminders)),
      body: body,
    );
  }
}

class _RuleTile extends StatelessWidget {
  const _RuleTile({required this.rule, required this.onTap});

  final RuleView rule;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).languageCode;
    final active = rule.active ?? false;
    final min = rule.minAmount ?? 1;
    return DashboardRow(
      onTap: onTap,
      icon: active ? Icons.notifications_active : Icons.notifications_off,
      accent: active ? BrandAccent.green : BrandAccent.navy,
      title: rule.name ?? '',
      subtitle: [
        offsetsLabel(l10n, rule.offsets),
        if (min > 1) l10n.remindersMinAmount(Money.format(min, locale: locale)),
      ].join(' · '),
      badge: StatusChip(
        label: active ? l10n.remindersRuleOn : l10n.remindersRuleOff,
        tone: active ? StatusTone.success : StatusTone.neutral,
      ),
    );
  }
}

/// Sets the quiet hours, or turns them off (sent as equal times).
class QuietHoursDialog extends ConsumerStatefulWidget {
  const QuietHoursDialog({super.key, this.current});

  final QuietHours? current;

  @override
  ConsumerState<QuietHoursDialog> createState() => _QuietHoursDialogState();
}

class _QuietHoursDialogState extends ConsumerState<QuietHoursDialog> {
  static const _defaultStart = TimeOfDay(hour: 21, minute: 0);
  static const _defaultEnd = TimeOfDay(hour: 9, minute: 0);

  late bool _on = widget.current != null && widget.current!.start != widget.current!.end;
  late TimeOfDay _start = _on ? widget.current!.start : _defaultStart;
  late TimeOfDay _end = _on ? widget.current!.end : _defaultEnd;
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  Future<void> _pick({required bool start}) async {
    final picked = await showTimePicker(context: context, initialTime: start ? _start : _end);
    if (picked == null || !mounted) return;
    setState(() => start ? _start = picked : _end = picked);
  }

  Future<void> _save() async {
    // Off is the same time at both ends.
    final hours = _on ? (start: _start, end: _end) : (start: _defaultEnd, end: _defaultEnd);
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(remindersRepositoryProvider).setQuietHours(hours, _key);
      if (mounted) Navigator.of(context).pop(true);
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (mounted) {
        setState(() {
          _busy = false;
          _error = errorText(context.l10n, error);
        });
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final localizations = MaterialLocalizations.of(context);
    final equal = _on && _start == _end;
    return AlertDialog(
      title: Text(l10n.remindersQuietHours),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          SwitchListTile(
            contentPadding: EdgeInsets.zero,
            title: Text(l10n.quietHoursOn),
            value: _on,
            onChanged: _busy ? null : (v) => setState(() => _on = v),
          ),
          if (_on) ...[
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.quietHoursFrom),
              trailing: Text(localizations.formatTimeOfDay(_start)),
              onTap: _busy ? null : () => _pick(start: true),
            ),
            ListTile(
              contentPadding: EdgeInsets.zero,
              title: Text(l10n.quietHoursUntil),
              trailing: Text(localizations.formatTimeOfDay(_end)),
              onTap: _busy ? null : () => _pick(start: false),
            ),
          ],
          if (equal) Text(l10n.quietHoursSameTime, style: TextStyle(color: Theme.of(context).colorScheme.error)),
          if (_error != null) Text(_error!, style: TextStyle(color: Theme.of(context).colorScheme.error)),
        ],
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(), child: Text(l10n.commonCancel)),
        FilledButton(onPressed: _busy || equal ? null : _save, child: Text(l10n.commonSave)),
      ],
    );
  }
}
