import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../master_data/presentation/common.dart';
import '../data/dispatch_repository.dart';

/// Owner only: how many days after confirming a dispatch it can still be
/// reversed.
class ReversalWindowTile extends ConsumerStatefulWidget {
  const ReversalWindowTile({super.key});

  @override
  ConsumerState<ReversalWindowTile> createState() => _ReversalWindowTileState();
}

class _ReversalWindowTileState extends ConsumerState<ReversalWindowTile> {
  final _key = CommandKey();
  bool _busy = false;

  Future<void> _change(int? current) async {
    final l10n = context.l10n;
    final chosen = await showDialog<(int?,)>(
      context: context,
      builder: (context) => _WindowDialog(days: current),
    );
    if (chosen == null || !mounted) return;
    setState(() => _busy = true);
    try {
      await ref.read(dispatchRepositoryProvider).updateSettings(chosen.$1, _key);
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
    final days = settings.value?.reversalWindowDays;
    return ListTile(
      leading: const Icon(Icons.undo),
      title: Text(l10n.settingsReversalWindow),
      subtitle: Text(switch (settings) {
        AsyncData() => days == null ? l10n.settingsReversalNoLimit : l10n.settingsReversalDays(days),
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

/// Asks for the number of days; empty for no limit. Pops a record so that
/// "no limit" (null) differs from closing the dialog.
class _WindowDialog extends StatefulWidget {
  const _WindowDialog({required this.days});

  final int? days;

  @override
  State<_WindowDialog> createState() => _WindowDialogState();
}

class _WindowDialogState extends State<_WindowDialog> {
  late final _days = TextEditingController(text: widget.days?.toString() ?? '');
  String? _error;

  @override
  void dispose() {
    _days.dispose();
    super.dispose();
  }

  void _submit() {
    final text = _days.text.trim();
    if (text.isEmpty) {
      Navigator.of(context).pop((null,));
      return;
    }
    final days = int.tryParse(text);
    if (days == null || days < 0 || days > 3650) {
      setState(() => _error = context.l10n.settingsReversalInvalid);
      return;
    }
    Navigator.of(context).pop((days,));
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(l10n.settingsReversalWindow),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(l10n.settingsReversalHelp, style: Theme.of(context).textTheme.bodySmall),
          const SizedBox(height: 12),
          TextField(
            controller: _days,
            autofocus: true,
            keyboardType: TextInputType.number,
            inputFormatters: [FilteringTextInputFormatter.digitsOnly],
            decoration: InputDecoration(
              labelText: l10n.settingsReversalDaysLabel,
              hintText: l10n.settingsReversalNoLimit,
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
