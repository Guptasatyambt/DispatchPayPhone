import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/candidate.dart';
import '../../../core/api/generated/models/customer_detail.dart';
import '../../../core/api/generated/models/open_item.dart';
import '../../../core/api/generated/models/product_detail.dart';
import '../../../core/api/generated/models/slot.dart';
import '../../../core/api/generated/models/voice_command_view.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/time/clock.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/value_text.dart';
import '../../audit/presentation/audit_texts.dart';
import '../../dispatches/presentation/dispatch_detail_screen.dart';
import '../../master_data/presentation/common.dart';
import '../../master_data/presentation/customer_form_screen.dart';
import '../../master_data/presentation/product_form_screen.dart';
import '../../orders/presentation/order_detail_screen.dart';
import '../../orders/presentation/product_lines.dart' show DateField;
import '../../payments/presentation/cash_receipts_screen.dart';
import '../../payments/presentation/cheques_screen.dart';
import '../../payments/presentation/claim_detail_screen.dart';
import '../../payments/presentation/claims_screen.dart';
import '../../speech/presentation/speech_panel.dart';
import '../data/voice_repository.dart';
import 'voice_texts.dart';

/// Says or types what to do, in Hindi or English. Speech is turned into
/// text on the phone and lands in the text box for checking first. Nothing happens
/// until the member checks the proposal and confirms it. Recent commands
/// from this phone are listed below.
class VoiceScreen extends ConsumerStatefulWidget {
  const VoiceScreen({super.key, this.initialText, this.initialLocale, this.embedded = false});

  /// Shown inside the menu's screen, which has its own app bar.
  final bool embedded;

  /// A transcript to edit and send again.
  final String? initialText;
  final String? initialLocale;

  @override
  ConsumerState<VoiceScreen> createState() => _VoiceScreenState();
}

class _VoiceScreenState extends ConsumerState<VoiceScreen> {
  late final _text = TextEditingController(text: widget.initialText);
  final _key = CommandKey();
  String? _locale;
  DateTime? _capturedAt;
  bool _busy = false;
  String? _error;

  /// Set when speech filled the box; typing over it keeps it (the member
  /// corrected what was heard), clearing the box goes back to typed.
  String? _asrVersion;

  @override
  void initState() {
    super.initState();
    _locale = widget.initialLocale;
    _capturedAt = ref.read(clockProvider)();
    _text.addListener(() {
      // The moment the member starts saying something new is when it was captured.
      if (_text.text.isEmpty) {
        _capturedAt = null;
        _asrVersion = null;
      }
      _capturedAt ??= ref.read(clockProvider)();
    });
  }

  @override
  void dispose() {
    _text.dispose();
    super.dispose();
  }

  String _localeOr(BuildContext context) =>
      _locale ?? (Localizations.localeOf(context).languageCode == 'hi' ? VoiceLocale.hindi : VoiceLocale.english);

  Future<void> _send() async {
    final l10n = context.l10n;
    if (_text.text.trim().isEmpty) {
      setState(() => _error = l10n.voiceEmpty);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final command = await ref
          .read(voiceRepositoryProvider)
          .submit(
            transcript: _text.text,
            locale: _localeOr(context),
            capturedAt: _capturedAt ?? ref.read(clockProvider)(),
            key: _key,
            asrVersion: _asrVersion ?? typedAsrVersion,
          );
      _key.reset();
      if (command.id == null) {
        // Saved on this phone: it joins the recent commands once it syncs.
        if (!mounted) return;
        _text.clear();
        setState(() => _busy = false);
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.syncQueuedOffline)));
        return;
      }
      await ref.read(voiceHistoryProvider.notifier).add(command);
      if (!mounted) return;
      _text.clear();
      setState(() => _busy = false);
      await pushPage<void>(context, VoiceCommandScreen(commandId: command.id!, initial: command));
    } on Object catch (error) {
      // A lost answer keeps the operation id: sending again returns the same command.
      if (!outcomeUnknown(error)) _key.reset();
      if (!mounted) return;
      setState(() {
        _busy = false;
        _error = errorText(l10n, error);
      });
    }
  }

  /// Puts what was heard in the box (after anything already there) to check and edit.
  void _heard(String text, String asrVersion) {
    final before = _text.text.trim();
    _text.text = before.isEmpty ? text : '$before $text';
    _text.selection = TextSelection.collapsed(offset: _text.text.length);
    setState(() {
      _asrVersion = asrVersion;
      _error = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final recent = ref.watch(voiceHistoryProvider);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Scaffold(
      appBar: widget.embedded ? null : AppBar(title: Text(l10n.featureVoiceCommands)),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(16, 0, 16, 32),
        children: [
          InfoBanner(text: l10n.voiceHelp),
          const SizedBox(height: 16),
          SegmentedButton<String>(
            segments: [
              ButtonSegment(value: VoiceLocale.hindi, label: Text(l10n.voiceHindi)),
              ButtonSegment(value: VoiceLocale.english, label: Text(l10n.voiceEnglish)),
            ],
            selected: {_localeOr(context)},
            onSelectionChanged: _busy ? null : (s) => setState(() => _locale = s.first),
          ),
          const SizedBox(height: 16),
          SpeechPanel(locale: _localeOr(context), enabled: !_busy, onText: _heard),
          TextField(
            controller: _text,
            enabled: !_busy,
            minLines: 3,
            maxLines: 6,
            maxLength: 1000,
            textInputAction: TextInputAction.newline,
            decoration: InputDecoration(
              labelText: l10n.voiceTranscript,
              hintText: l10n.voiceTranscriptHint,
              border: const OutlineInputBorder(),
            ),
          ),
          if (_error != null) Text(_error!, style: TextStyle(color: theme.colorScheme.error)),
          const SizedBox(height: 8),
          BusyButton(busy: _busy, onPressed: _send, label: l10n.voiceSend),
          if (recent.isNotEmpty) ...[
            const SizedBox(height: 16),
            SectionHeader(l10n.voiceRecent),
            for (final r in recent)
              ListTile(
                contentPadding: EdgeInsets.zero,
                leading: const Icon(Icons.record_voice_over_outlined),
                title: Text(r.transcript, maxLines: 2, overflow: TextOverflow.ellipsis),
                subtitle: Text(LocalDate.fromDateTime(r.createdAt.toLocal()).format(locale)),
                trailing: const Icon(Icons.chevron_right),
                onTap: () => pushPage<void>(context, VoiceCommandScreen(commandId: r.id)),
              ),
          ],
        ],
      ),
    );
  }
}

/// One voice command: waits while the backend reads it, then shows the
/// proposal in plain words with what will happen, asks about anything
/// unclear, and runs it only when the member confirms the exact revision
/// shown. Confirming again after a lost answer reuses the same key, so the
/// action happens once.
class VoiceCommandScreen extends ConsumerStatefulWidget {
  const VoiceCommandScreen({super.key, required this.commandId, this.initial});

  final String commandId;

  /// The command as just submitted, to show before the first check.
  final VoiceCommandView? initial;

  @override
  ConsumerState<VoiceCommandScreen> createState() => _VoiceCommandScreenState();
}

class _VoiceCommandScreenState extends ConsumerState<VoiceCommandScreen> {
  late VoiceCommandView? _view = widget.initial;
  Object? _loadError;
  Timer? _poll;
  int _polls = 0;
  bool _busy = false;

  final _clarifyKey = CommandKey();
  final _confirmKey = CommandKey();
  final _cancelKey = CommandKey();
  final _rereadKey = CommandKey();

  /// Customers and products added from this screen for open items, by field:
  /// the backend only finds them when it reads the command again.
  final _added = <String, String>{};

  /// The member's answers to open items, by field: a candidate id or a value.
  final _picks = <String, String>{};
  final _values = <String, TextEditingController>{};

  @override
  void initState() {
    super.initState();
    if (_view == null || VoiceStatus.working(_view!.status?.json)) {
      _schedule(first: _view == null);
    }
  }

  @override
  void dispose() {
    _poll?.cancel();
    for (final c in _values.values) {
      c.dispose();
    }
    super.dispose();
  }

  bool get _pollingDone => _polls >= voicePollDelays.length;

  void _schedule({bool first = false}) {
    _poll?.cancel();
    if (first) {
      _load();
      return;
    }
    if (_pollingDone) return;
    _poll = Timer(voicePollDelays[_polls++], _load);
  }

  Future<void> _load() async {
    try {
      final view = await ref.read(voiceRepositoryProvider).get(widget.commandId);
      if (!mounted) return;
      setState(() {
        _loadError = null;
        _show(view);
      });
      if (VoiceStatus.working(view.status?.json)) _schedule();
    } on Object catch (error) {
      if (!mounted) return;
      setState(() => _loadError = error);
    }
  }

  /// Checks again by hand after the automatic checks ran out.
  void _checkAgain() {
    setState(() => _polls = 0);
    _load();
  }

  void _show(VoiceCommandView view) {
    final oldRevision = _view?.proposal?.revision;
    _view = view;
    if (view.proposal?.revision != oldRevision) {
      // A new revision: earlier answers were for the old one.
      _picks.clear();
      _added.clear();
      for (final item in view.proposal?.openItems ?? const <OpenItem>[]) {
        if (item.kind == OpenItemKind.pick && item.suggested != null) _picks[item.field ?? ''] = item.suggested!;
      }
    }
  }

  bool _isConflict(Object error) => AppFailure.from(error).code == ErrorCodes.versionConflict;

  Future<void> _command(Future<VoiceCommandView> Function() action, CommandKey key, {String? done}) async {
    final l10n = context.l10n;
    setState(() => _busy = true);
    try {
      final view = await action();
      key.reset();
      if (!mounted) return;
      setState(() => _show(view));
      if (done != null) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(done)));
      if (VoiceStatus.working(view.status?.json)) {
        _polls = 0;
        _schedule();
      }
    } on Object catch (error) {
      if (!outcomeUnknown(error)) key.reset();
      if (!mounted) return;
      if (_isConflict(error)) {
        // Someone (or something) changed the proposal: show the current one.
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.voiceProposalChanged)));
        await _load();
      } else {
        await showDialog<void>(
          context: context,
          builder: (context) => AlertDialog(
            content: Text(errorText(l10n, error)),
            actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
          ),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  Future<void> _clarify(VoiceCommandView view) {
    final values = {
      for (final e in _values.entries)
        if (e.value.text.trim().isNotEmpty) e.key: e.value.text,
    };
    return _command(
      () => ref
          .read(voiceRepositoryProvider)
          .clarify(
            widget.commandId,
            revision: view.proposal!.revision!,
            picks: Map.of(_picks),
            values: values,
            key: _clarifyKey,
          ),
      _clarifyKey,
    );
  }

  Future<void> _confirm(VoiceCommandView view) => _command(
    () => ref
        .read(voiceRepositoryProvider)
        .confirm(widget.commandId, revision: view.proposal!.revision!, hash: view.proposal!.hash!, key: _confirmKey),
    _confirmKey,
  );

  Future<void> _cancel() async {
    final l10n = context.l10n;
    final sure = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.voiceCancelTitle),
        content: Text(l10n.voiceCancelBody),
        actions: [
          TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.voiceKeep)),
          FilledButton(onPressed: () => Navigator.of(context).pop(true), child: Text(l10n.voiceCancel)),
        ],
      ),
    );
    if (sure != true || !mounted) return;
    await _command(
      () => ref.read(voiceRepositoryProvider).cancel(widget.commandId, _cancelKey),
      _cancelKey,
      done: l10n.voiceCancelled,
    );
  }

  /// Opens the form to add the customer or product an open item names, with
  /// the words heard as its name.
  Future<void> _add(OpenItem item, _Missing missing) async {
    final name = item.mention?.trim();
    final Object? saved = await pushPage<Object>(context, switch (missing) {
      _Missing.customer => CustomerFormScreen(initialName: name),
      _Missing.product => ProductFormScreen(initialName: name),
    });
    if (saved == null || !mounted) return;
    final savedName = switch (saved) {
      final CustomerDetail c => c.name,
      final ProductDetail p => p.name,
      _ => null,
    };
    setState(() => _added[item.field ?? ''] = savedName ?? name ?? '');
  }

  /// Cancels this command and sends its words again as a new one, so the
  /// backend finds what was just added. Answers to this command cannot name a
  /// record it did not propose.
  Future<void> _readAgain(VoiceCommandView view) async {
    final repository = ref.read(voiceRepositoryProvider);
    setState(() => _busy = true);
    try {
      if (VoiceStatus.cancellable(view.status?.json)) {
        try {
          await repository.cancel(widget.commandId, _cancelKey);
        } on Object {
          // It may have expired or ended meanwhile; the new command stands on its own.
        }
      }
      final command = await repository.submit(
        transcript: view.transcript ?? '',
        locale: view.locale ?? VoiceLocale.english,
        capturedAt: view.capturedAt ?? ref.read(clockProvider)(),
        asrVersion: view.asrVersion ?? typedAsrVersion,
        key: _rereadKey,
      );
      _rereadKey.reset();
      await ref.read(voiceHistoryProvider.notifier).add(command);
      if (!mounted) return;
      await Navigator.of(context).pushReplacement(
        MaterialPageRoute<void>(
          builder: (_) => VoiceCommandScreen(commandId: command.id!, initial: command),
        ),
      );
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _rereadKey.reset();
      if (!mounted) return;
      setState(() => _busy = false);
      showFailureSnackBar(context, error);
    }
  }

  void _resend(VoiceCommandView view) => Navigator.of(context).pushReplacement(
    MaterialPageRoute<void>(
      builder: (_) => VoiceScreen(initialText: view.transcript, initialLocale: view.locale),
    ),
  );

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final view = _view;
    final status = view?.status?.json;
    final proposal = view?.proposal;
    final open = proposal?.openItems ?? const <OpenItem>[];
    final answerable = open.any(
      (i) => i.kind == OpenItemKind.value || (i.kind == OpenItemKind.pick && (i.candidates?.isNotEmpty ?? false)),
    );
    final readAgain = _added.isNotEmpty && view != null && view.transcript != null && !VoiceStatus.isFinal(status);
    final actions = <Widget>[
      if (view != null && VoiceStatus.cancellable(status))
        TextButton(onPressed: _busy ? null : _cancel, child: Text(l10n.voiceCancel)),
      if (readAgain)
        FilledButton.icon(
          onPressed: _busy ? null : () => _readAgain(view),
          icon: const Icon(Icons.replay),
          label: Text(l10n.voiceReadAgain),
        )
      else if (status == VoiceStatus.needsClarification && answerable)
        FilledButton(onPressed: _busy ? null : () => _clarify(view!), child: Text(l10n.voiceAnswer)),
      if (status == VoiceStatus.readyToConfirm && (proposal?.readyToConfirm ?? false))
        FilledButton.icon(
          onPressed: _busy ? null : () => _confirm(view!),
          icon: const Icon(Icons.check),
          label: Text(l10n.voiceConfirm),
        ),
    ];
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.featureVoiceCommands),
        actions: [IconButton(onPressed: _busy ? null : _checkAgain, icon: const Icon(Icons.refresh))],
      ),
      body: view == null
          ? (_loadError == null ? const LoadingView() : ErrorView(error: _loadError!, onRetry: _checkAgain))
          : RefreshIndicator(
              onRefresh: _load,
              child: ListView(padding: const EdgeInsets.only(bottom: 24), children: _body(view)),
            ),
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

  List<Widget> _body(VoiceCommandView view) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final status = view.status?.json;
    final (state, tone) = voiceState(l10n, status);
    final proposal = view.proposal;
    final intent = proposal?.intent ?? view.intent;
    final expires = view.expiresAt;
    return [
      ListTile(
        title: Text(intentLabel(l10n, intent), style: theme.textTheme.titleLarge),
        trailing: StatusChip(label: state, tone: tone),
      ),
      if (view.transcript != null)
        Padding(
          padding: const EdgeInsets.fromLTRB(16, 0, 16, 8),
          child: Text('“${view.transcript}”', style: theme.textTheme.bodyLarge?.copyWith(fontStyle: FontStyle.italic)),
        ),
      if (_loadError != null)
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(errorText(l10n, _loadError!), style: TextStyle(color: theme.colorScheme.error)),
        ),
      ...switch (status) {
        VoiceStatus.received => [
          const Padding(padding: EdgeInsets.symmetric(horizontal: 16), child: LinearProgressIndicator()),
          Padding(padding: const EdgeInsets.all(16), child: Text(l10n.voiceReading)),
          if (_pollingDone)
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: OutlinedButton(onPressed: _checkAgain, child: Text(l10n.voiceCheckAgain)),
            ),
        ],
        VoiceStatus.needsClarification || VoiceStatus.readyToConfirm => [
          if (proposal != null) ..._proposal(view),
          if (expires != null && !VoiceStatus.isFinal(status))
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
              child: Text(
                l10n.voiceExpires(TimeOfDay.fromDateTime(expires.toLocal()).format(context)),
                style: theme.textTheme.bodySmall,
              ),
            ),
        ],
        VoiceStatus.executed => _executed(view),
        VoiceStatus.answered => _answered(view),
        VoiceStatus.cancelled => [InfoBanner(text: l10n.voiceCancelledNote)],
        _ => _ended(view),
      },
    ];
  }

  List<Widget> _proposal(VoiceCommandView view) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final proposal = view.proposal!;
    final slots = proposal.slots ?? const <String, Slot>{};
    final open = proposal.openItems ?? const <OpenItem>[];
    return [
      for (final e in slots.entries) DetailRow(slotLabel(e.key), Text(e.value.label ?? e.value.value ?? '')),
      Card(
        margin: const EdgeInsets.fromLTRB(12, 12, 12, 4),
        color: theme.colorScheme.secondaryContainer,
        child: ListTile(
          leading: const Icon(Icons.info_outline),
          title: Text(effectText(l10n, proposal.intent ?? view.intent)),
          subtitle: Text(open.isEmpty ? l10n.voiceNothingYet : l10n.voiceAnswerFirst),
        ),
      ),
      if (open.isNotEmpty) ...[SectionHeader(l10n.voiceOpenItems), for (final item in open) _openItem(item)],
    ];
  }

  Widget _openItem(OpenItem item) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final field = item.field ?? '';
    final reason = openReasonText(l10n, item.reason);
    final candidates = item.candidates ?? const <Candidate>[];
    final missing = _Missing.of(field);
    final notFound =
        item.reason == 'NOT_FOUND' || (item.kind == OpenItemKind.pick && candidates.isEmpty); // l10n-ignore
    final canAdd = switch (missing) {
      _Missing.customer => holds(ref, 'CUSTOMER_MANAGE'),
      _Missing.product => holds(ref, 'PRODUCT_MANAGE'),
      null => false,
    };
    final added = _added[field];
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 4, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(slotLabel(field), style: theme.textTheme.titleSmall),
          Text(
            [if (item.mention != null) l10n.voiceHeard(item.mention!), if (reason.isNotEmpty) reason].join(' · '),
            style: theme.textTheme.bodySmall,
          ),
          const SizedBox(height: 6),
          if (added != null)
            Card(
              margin: EdgeInsets.zero,
              color: theme.colorScheme.secondaryContainer,
              child: ListTile(leading: const Icon(Icons.check_circle_outline), title: Text(l10n.voiceAdded(added))),
            )
          else if (missing != null && notFound) ...[
            if (candidates.isEmpty) Padding(padding: const EdgeInsets.only(bottom: 6), child: Text(l10n.voiceNoMatch)),
            if (canAdd)
              FilledButton.tonalIcon(
                onPressed: _busy ? null : () => _add(item, missing),
                icon: Icon(missing == _Missing.customer ? Icons.person_add_alt : Icons.add_box_outlined),
                label: Text(missing == _Missing.customer ? l10n.voiceAddCustomer : l10n.voiceAddProduct),
              )
            else
              Text(l10n.voiceAskToAdd, style: theme.textTheme.bodySmall),
          ] else if (item.kind == OpenItemKind.pick && candidates.isEmpty)
            Text(l10n.voiceNoMatch)
          else
            switch (item.kind) {
              OpenItemKind.pick => Wrap(
                spacing: 8,
                runSpacing: 4,
                children: [
                  for (final c in item.candidates ?? const <Candidate>[])
                    ChoiceChip(
                      label: Text(c.label ?? c.id ?? ''),
                      selected: _picks[field] == c.id,
                      onSelected: _busy || c.id == null ? null : (_) => setState(() => _picks[field] = c.id!),
                    ),
                ],
              ),
              OpenItemKind.value when _isDate(field) => _dateValue(field),
              OpenItemKind.value => TextField(
                controller: _values.putIfAbsent(field, TextEditingController.new),
                enabled: !_busy,
                decoration: InputDecoration(labelText: slotLabel(field)),
              ),
              _ => _restate(field),
            },
          // The right one may be missing from several matches: offer to add it too.
          if (added == null && !notFound && canAdd && item.kind == OpenItemKind.pick && missing != null)
            TextButton.icon(
              style: TextButton.styleFrom(padding: EdgeInsets.zero, visualDensity: VisualDensity.compact),
              onPressed: _busy ? null : () => _add(item, missing),
              icon: const Icon(Icons.add, size: 18),
              label: Text(missing == _Missing.customer ? l10n.voiceNotInListCustomer : l10n.voiceNotInListProduct),
            ),
        ],
      ),
    );
  }

  /// A date the backend asks for: picked on a calendar and sent as yyyy-MM-dd,
  /// the only form it accepts.
  static bool _isDate(String field) => field.toLowerCase().contains('date');

  Widget _dateValue(String field) {
    final controller = _values.putIfAbsent(field, TextEditingController.new);
    final picked = LocalDate.tryParse(controller.text);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return DateField(
      label: slotLabel(field),
      value: picked?.format(locale) ?? '',
      onTap: _busy
          ? null
          : () async {
              final today = ref.read(clockProvider)();
              final initial = picked == null ? today : DateTime(picked.year, picked.month, picked.day);
              final date = await showDatePicker(
                context: context,
                initialDate: initial,
                firstDate: DateTime(today.year - 1),
                lastDate: DateTime(today.year + 2, 12, 31),
              );
              if (date == null || !mounted) return;
              setState(() => controller.text = LocalDate.fromDateTime(date).toWire());
            },
    );
  }

  /// An item the backend cannot take as an answer (no items heard, say): the
  /// words must be sent again, so offer that right here.
  Widget _restate(String field) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final view = _view;
    final items = RegExp(r'^(items|lines|products?)$').hasMatch(field.toLowerCase());
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(items ? l10n.voiceRestateItems : l10n.voiceRestate, style: TextStyle(color: theme.colorScheme.error)),
        if (view != null && view.transcript != null && !VoiceStatus.isFinal(view.status?.json))
          Padding(
            padding: const EdgeInsets.only(top: 6),
            child: OutlinedButton.icon(
              onPressed: _busy ? null : () => _restateAgain(view),
              icon: const Icon(Icons.edit_outlined),
              label: Text(l10n.voiceEditResend),
            ),
          ),
      ],
    );
  }

  /// Cancels this command (it cannot be finished) and opens its words to edit and send again.
  Future<void> _restateAgain(VoiceCommandView view) async {
    if (VoiceStatus.cancellable(view.status?.json)) {
      setState(() => _busy = true);
      try {
        await ref.read(voiceRepositoryProvider).cancel(widget.commandId, _cancelKey);
        _cancelKey.reset();
      } on Object {
        // It may have expired meanwhile; the new command stands on its own.
      }
      if (!mounted) return;
      setState(() => _busy = false);
    }
    _resend(view);
  }

  List<Widget> _executed(VoiceCommandView view) {
    final l10n = context.l10n;
    final result = view.result;
    final page = _resultPage(result?.type, result?.id);
    return [
      InfoBanner(text: l10n.voiceDone),
      if (result != null)
        ListTile(
          leading: const Icon(Icons.check_circle_outline),
          title: Text(resourceLabel(l10n, result.type)),
          subtitle: Text(l10n.voiceCreated),
          trailing: page == null ? null : const Icon(Icons.chevron_right),
          onTap: page == null ? null : () => pushPage<void>(context, page),
        ),
    ];
  }

  /// The screen of what a command created, when the app has one.
  Widget? _resultPage(String? type, String? id) {
    if (type == null || id == null) return null;
    final t = type.toLowerCase();
    if (t.contains('dispatch')) return holds(ref, 'DISPATCH_READ') ? DispatchDetailScreen(dispatchId: id) : null;
    if (t.contains('order')) return holds(ref, 'ORDER_READ') ? OrderDetailScreen(orderId: id) : null;
    if (t.contains('cash')) return CashReceiptDetailScreen(receiptId: id);
    if (t.contains('cheque')) return ChequeDetailScreen(chequeId: id);
    if (t.contains('claim')) return ClaimDetailScreen(claimId: id);
    return null;
  }

  List<Widget> _answered(VoiceCommandView view) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    if (view.answerError != null) {
      final text = view.answerError == ErrorCodes.accessDenied ? l10n.errorAccessDenied : l10n.voiceNoAnswer;
      return [InfoBanner(text: text)];
    }
    final answer = view.answer;
    return [
      SectionHeader(l10n.voiceAnswerTitle),
      if (answer is Map)
        for (final e in answer.entries) DetailRow(fieldLabel('${e.key}'), Text(valueText(e.value, l10n.auditNoValue)))
      else if (answer is List)
        for (final a in answer)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 2),
            child: Text(valueText(a, l10n.auditNoValue)),
          )
      else
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Text(valueText(answer, l10n.auditNoValue), style: theme.textTheme.titleMedium),
        ),
    ];
  }

  /// Needs split, unsupported, failed or expired: say why and offer to try again.
  List<Widget> _ended(VoiceCommandView view) {
    final l10n = context.l10n;
    final message = switch (view.status?.json) {
      VoiceStatus.needsSplit => l10n.voiceSplit,
      VoiceStatus.unsupported => l10n.voiceUnsupported,
      VoiceStatus.expired => l10n.voiceExpired,
      _ => l10n.voiceFailed,
    };
    return [
      InfoBanner(text: message),
      Padding(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            FilledButton.icon(
              onPressed: () => _resend(view),
              icon: const Icon(Icons.edit_outlined),
              label: Text(l10n.voiceEditResend),
            ),
            const SizedBox(height: 8),
            Text(l10n.voiceOrByHand, style: Theme.of(context).textTheme.bodySmall),
          ],
        ),
      ),
    ];
  }
}

/// What an open item asks for that can be added from the voice screen.
enum _Missing {
  customer,
  product;

  /// From the item's field ("customer", "items[0].product" …).
  static _Missing? of(String field) {
    final f = field.toLowerCase();
    if (f.contains('customer')) return customer;
    if (RegExp(r'quantity|unit|price|amount|rate|discount|date').hasMatch(f)) return null;
    if (f.contains('product') || f.contains('item') || f.contains('sku')) return product;
    return null;
  }
}
