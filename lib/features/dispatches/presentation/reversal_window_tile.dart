import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/dispatch_settings.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../master_data/presentation/common.dart';
import '../data/dispatch_repository.dart';

/// Owner only: how many days after confirming a dispatch it can still be
/// reversed.
class ReversalWindowTile extends StatelessWidget {
  const ReversalWindowTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _DaysTile(
      icon: Icons.undo,
      title: l10n.settingsReversalWindow,
      help: l10n.settingsReversalHelp,
      noLimit: l10n.settingsReversalNoLimit,
      invalid: l10n.settingsReversalInvalid,
      daysOf: (settings) => settings.reversalWindowDays,
      describe: (days) => days == null ? l10n.settingsReversalNoLimit : l10n.settingsReversalDays(days),
      save: (repository, days, key) => repository.updateSettings(days, key),
    );
  }
}

/// Owner only: how many days before its expiry a batch is warned about, on
/// dispatches and in the near-expiry report.
class NearExpiryDaysTile extends StatelessWidget {
  const NearExpiryDaysTile({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return _DaysTile(
      icon: Icons.hourglass_bottom_outlined,
      title: l10n.settingsNearExpiry,
      help: l10n.settingsNearExpiryHelp,
      invalid: l10n.settingsNearExpiryInvalid,
      daysOf: (settings) => settings.nearExpiryDays,
      describe: (days) => days == null ? '—' : l10n.settingsNearExpiryDays(days), // l10n-ignore
      save: (repository, days, key) => repository.updateNearExpiryDays(days!, key),
    );
  }
}

/// A setting counted in days, changed in a dialog.
class _DaysTile extends ConsumerStatefulWidget {
  const _DaysTile({
    required this.icon,
    required this.title,
    required this.help,
    required this.invalid,
    required this.daysOf,
    required this.describe,
    required this.save,
    this.noLimit,
  });

  final IconData icon;
  final String title;
  final String help;
  final String invalid;

  /// Shown for an empty value; null when the setting needs a number.
  final String? noLimit;
  final int? Function(DispatchSettings settings) daysOf;
  final String Function(int? days) describe;
  final Future<DispatchSettings> Function(DispatchRepository repository, int? days, CommandKey key) save;

  @override
  ConsumerState<_DaysTile> createState() => _DaysTileState();
}

class _DaysTileState extends ConsumerState<_DaysTile> {
  final _key = CommandKey();
  bool _busy = false;

  Future<void> _change(int? current) async {
    final l10n = context.l10n;
    final chosen = await showDialog<(int?,)>(
      context: context,
      builder: (context) => _DaysDialog(tile: widget, days: current),
    );
    if (chosen == null || !mounted) return;
    setState(() => _busy = true);
    try {
      await widget.save(ref.read(dispatchRepositoryProvider), chosen.$1, _key);
      _key.reset();
      ref.invalidate(dispatchSettingsProvider);
      if (mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.orderSaved)));
      }
    } on Object catch (error) {
      if (!outcomeUnknown(error)) _key.reset();
      if (mounted) {
        ScaffoldMessenger.of(
          context,
        ).showSnackBar(SnackBar(content: Text(failureMessage(l10n, AppFailure.from(error)))));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final settings = ref.watch(dispatchSettingsProvider);
    final loaded = settings.value;
    final days = loaded == null ? null : widget.daysOf(loaded);
    return ListTile(
      leading: Icon(widget.icon),
      title: Text(widget.title),
      subtitle: Text(switch (settings) {
        AsyncData() => widget.describe(days),
        AsyncError(:final error) => failureMessage(l10n, AppFailure.from(error)),
        _ => '…', // l10n-ignore
      }),
      trailing: _busy
          ? const SizedBox.square(dimension: 24, child: CircularProgressIndicator(strokeWidth: 2))
          : const Icon(Icons.edit_outlined),
      onTap: switch (settings) {
        AsyncData() when !_busy => () => _change(days),
        AsyncError() => () => ref.invalidate(dispatchSettingsProvider),
        _ => null,
      },
    );
  }
}

/// Asks for the number of days; empty for no limit, where allowed. Pops a record so that
/// "no limit" (null) differs from closing the dialog.
class _DaysDialog extends StatefulWidget {
  const _DaysDialog({required this.tile, required this.days});

  final _DaysTile tile;
  final int? days;

  @override
  State<_DaysDialog> createState() => _DaysDialogState();
}

class _DaysDialogState extends State<_DaysDialog> {
  late final _days = TextEditingController(text: widget.days?.toString() ?? '');
  String? _error;

  @override
  void dispose() {
    _days.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _days.text.trim();
    if (text.isEmpty && widget.tile.noLimit != null) {
      Navigator.of(context).pop((null,));
      return;
    }
    final days = int.tryParse(text);
    if (days == null || days < 0 || days > 3650) {
      setState(() => _error = widget.tile.invalid);
      return;
    }
    Navigator.of(context).pop((days,));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.tile.title),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(widget.tile.help, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 12),
          TextField(
            controller: _days,
            autofocus: true,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: l10n.settingsReversalDaysLabel,
              hintText: widget.tile.noLimit,
              errorText: _error,
            ),
            onSubmitted: (_) => _submit(),
          ),
        ],
      ),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonCancel)),
        FilledButton(onPressed: _submit, child: Text(l10n.commonSave)),
      ],
    );
  }
}
