import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/sms_consent_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../master_data/presentation/common.dart';
import '../data/reminders_repository.dart';
import 'deliveries_screen.dart';
import 'inline_error_tile.dart';
import 'reminder_texts.dart';

/// On a customer's page, for members who send reminders: whether the
/// customer agreed to SMS reminders, recording that they agreed or said no,
/// and the reminders sent to them.
class SmsConsentSection extends ConsumerWidget {
  const SmsConsentSection({super.key, required this.customerId, required this.customerName});

  final String customerId;
  final String customerName;

  Future<void> _optIn(BuildContext context, WidgetRef ref) async {
    final saved = await showDialog<SmsConsentView>(
      context: context,
      builder: (_) => _ConsentDialog(customerId: customerId, optIn: true),
    );
    if (saved != null) ref.invalidate(smsConsentProvider(customerId));
  }

  Future<void> _optOut(BuildContext context, WidgetRef ref) async {
    final saved = await showDialog<SmsConsentView>(
      context: context,
      builder: (_) => _ConsentDialog(customerId: customerId, optIn: false),
    );
    if (saved != null) ref.invalidate(smsConsentProvider(customerId));
  }

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final consent = ref.watch(smsConsentProvider(customerId));
    final view = consent.value;
    final state = view?.consent?.json;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        SectionHeader(
          l10n.consentTitle,
          action: view == null
              ? null
              : state == SmsConsent.optedIn
              ? TextButton(onPressed: () => _optOut(context, ref), child: Text(l10n.consentOptOut))
              : TextButton(onPressed: () => _optIn(context, ref), child: Text(l10n.consentOptIn)),
        ),
        switch (consent) {
          AsyncData(:final value) => Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              ListTile(
                leading: Icon(
                  state == SmsConsent.optedIn ? Icons.mark_chat_read_outlined : Icons.speaker_notes_off_outlined,
                ),
                title: Text(switch (state) {
                  SmsConsent.optedIn => l10n.consentOptedIn,
                  SmsConsent.optedOut => l10n.consentOptedOut,
                  _ => l10n.consentNone,
                }),
                subtitle: state == SmsConsent.none || value.recordedAt == null
                    ? null
                    : Text(
                        [
                          if (state == SmsConsent.optedIn && value.source != null)
                            consentSourceLabel(l10n, value.source!.json),
                          LocalDate.fromDateTime(value.recordedAt!.toLocal()).format(locale),
                          ?value.note,
                        ].join(' · '),
                      ),
              ),
              if (value.hasPhone == false)
                Padding(
                  padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
                  child: Text(l10n.consentNoPhone, style: TextStyle(color: theme.colorScheme.error)),
                ),
            ],
          ),
          AsyncError(:final error) => InlineErrorTile(
            error: error,
            onRetry: () => ref.invalidate(smsConsentProvider(customerId)),
          ),
          _ => const Padding(padding: EdgeInsets.all(16), child: LinearProgressIndicator()),
        },
        ListTile(
          leading: const Icon(Icons.sms_outlined),
          title: Text(l10n.deliveriesTitle),
          trailing: const Icon(Icons.chevron_right),
          onTap: () => pushPage<void>(context, DeliveriesScreen(customerId: customerId, customerName: customerName)),
        ),
      ],
    );
  }
}

/// Records that the customer agreed ([optIn], with how) or said no.
class _ConsentDialog extends ConsumerStatefulWidget {
  const _ConsentDialog({required this.customerId, required this.optIn});

  final String customerId;
  final bool optIn;

  @override
  ConsumerState<_ConsentDialog> createState() => _ConsentDialogState();
}

class _ConsentDialogState extends ConsumerState<_ConsentDialog> {
  ConsentSource? _source;
  final _note = TextEditingController();
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _note.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final repository = ref.read(remindersRepositoryProvider);
    final note = _note.text.trim().isEmpty ? null : _note.text.trim();
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final saved = widget.optIn
          ? await repository.optIn(widget.customerId, _source!, note, _key)
          : await repository.optOut(widget.customerId, note, _key);
      if (mounted) Navigator.of(context).pop(saved);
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
    final theme = Theme.of(context);
    final ready = !_busy && (!widget.optIn || _source != null);
    return AlertDialog(
      title: Text(widget.optIn ? l10n.consentOptInTitle : l10n.consentOptOutTitle),
      content: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (widget.optIn) ...[
              Text(l10n.consentHow, style: theme.textTheme.labelLarge),
              RadioGroup<ConsentSource>(
                groupValue: _source,
                onChanged: (s) {
                  if (!_busy) setState(() => _source = s);
                },
                child: Column(
                  children: [
                    for (final s in ConsentSource.values)
                      RadioListTile<ConsentSource>(
                        contentPadding: EdgeInsets.zero,
                        value: s,
                        title: Text(consentSourceLabel(l10n, s.wire)),
                      ),
                  ],
                ),
              ),
            ] else
              Text(l10n.consentOptOutBody),
            const SizedBox(height: 8),
            TextField(
              controller: _note,
              enabled: !_busy,
              maxLength: ReminderLimits.noteMax,
              textCapitalization: TextCapitalization.sentences,
              decoration: InputDecoration(labelText: l10n.stockNote),
            ),
            if (_error != null) Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
          ],
        ),
      ),
      actions: [
        TextButton(onPressed: _busy ? null : () => Navigator.of(context).pop(), child: Text(l10n.commonCancel)),
        FilledButton(onPressed: ready ? _save : null, child: Text(widget.optIn ? l10n.commonSave : l10n.consentOptOut)),
      ],
    );
  }
}
