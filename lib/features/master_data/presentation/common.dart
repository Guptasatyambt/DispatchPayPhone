import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';

/// Whether the member holds [permission] in the selected business.
bool holds(WidgetRef ref, String permission) => ref.watch(businessAccessProvider).value?.has(permission) ?? false;

/// Opens a full-screen page above the menu shell.
Future<T?> pushPage<T>(BuildContext context, Widget page) =>
    Navigator.of(context, rootNavigator: true).push<T>(MaterialPageRoute(builder: (_) => page));

/// The message for [error] next to [field], or for the whole form.
String errorText(AppLocalizations l10n, Object error, {String? field}) {
  final failure = AppFailure.from(error);
  if (field != null) {
    final byField = failure.fieldMessages[field];
    if (byField != null) return byField;
  }
  return failureMessage(l10n, failure);
}

/// Whether a command's outcome is unknown (no answer), so a retry must reuse
/// its idempotency key; any answer means the next try is a new action.
bool outcomeUnknown(Object error) {
  final kind = AppFailure.from(error).kind;
  return kind == FailureKind.network || kind == FailureKind.timeout;
}

/// A search box that reports what was typed once typing pauses.
class SearchBox extends StatefulWidget {
  const SearchBox({super.key, required this.hint, required this.onChanged});

  final String hint;
  final ValueChanged<String> onChanged;

  @override
  State<SearchBox> createState() => _SearchBoxState();
}

class _SearchBoxState extends State<SearchBox> {
  final _controller = TextEditingController();
  Timer? _debounce;

  @override
  void dispose() {
    _debounce?.cancel();
    _controller.dispose();
    super.dispose();
  }

  void _changed(String value) {
    _debounce?.cancel();
    _debounce = Timer(const Duration(milliseconds: 350), () => widget.onChanged(value.trim()));
    setState(() {});
  }

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(16, 12, 16, 8),
    child: TextField(
      controller: _controller,
      onChanged: _changed,
      textInputAction: TextInputAction.search,
      decoration: InputDecoration(
        hintText: widget.hint,
        prefixIcon: const Icon(Icons.search),
        border: const OutlineInputBorder(),
        isDense: true,
        suffixIcon: _controller.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.clear),
                tooltip: context.l10n.mdClearSearch,
                onPressed: () {
                  _controller.clear();
                  _changed('');
                },
              ),
      ),
    ),
  );
}

/// A one-field dialog (a godown name, an alias) that sends [submit] and stays
/// open with the error if it fails. Returns what [submit] returned.
Future<T?> showTextEntryDialog<T>({
  required BuildContext context,
  required String title,
  required String label,
  required int maxLength,
  required Future<T> Function(String value) submit,
  String? field,
  String initial = '',
  String? helper,
  TextInputType? keyboardType,
  List<TextInputFormatter>? inputFormatters,
  String? Function(String value)? validate,
}) => showDialog<T>(
  context: context,
  builder: (_) => _TextEntryDialog<T>(
    title: title,
    label: label,
    maxLength: maxLength,
    submit: submit,
    field: field,
    initial: initial,
    helper: helper,
    keyboardType: keyboardType,
    inputFormatters: inputFormatters,
    validate: validate,
  ),
);

class _TextEntryDialog<T> extends StatefulWidget {
  const _TextEntryDialog({
    required this.title,
    required this.label,
    required this.maxLength,
    required this.submit,
    required this.field,
    required this.initial,
    required this.helper,
    this.keyboardType,
    this.inputFormatters,
    this.validate,
  });

  final String title;
  final String label;
  final int maxLength;
  final Future<T> Function(String value) submit;
  final String? field;
  final String initial;
  final String? helper;
  final TextInputType? keyboardType;
  final List<TextInputFormatter>? inputFormatters;

  /// Checks the trimmed value before sending; returns the problem, if any.
  final String? Function(String value)? validate;

  @override
  State<_TextEntryDialog<T>> createState() => _TextEntryDialogState<T>();
}

class _TextEntryDialogState<T> extends State<_TextEntryDialog<T>> {
  late final _controller = TextEditingController(text: widget.initial);
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    if (_controller.text.trim().isEmpty) {
      setState(() => _error = l10n.mdRequired);
      return;
    }
    final problem = widget.validate?.call(_controller.text.trim());
    if (problem != null) {
      setState(() => _error = problem);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final result = await widget.submit(_controller.text.trim());
      if (mounted) Navigator.of(context).pop(result);
    } on Object catch (error) {
      if (mounted) setState(() => _error = errorText(l10n, error, field: widget.field));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return AlertDialog(
      title: Text(widget.title),
      content: TextField(
        controller: _controller,
        autofocus: true,
        enabled: !_busy,
        maxLength: widget.maxLength,
        keyboardType: widget.keyboardType,
        inputFormatters: widget.inputFormatters,
        textCapitalization: widget.keyboardType == null ? TextCapitalization.sentences : TextCapitalization.none,
        onSubmitted: (_) => _save(),
        decoration: InputDecoration(
          labelText: widget.label,
          helperText: widget.helper,
          helperMaxLines: 3,
          errorText: _error,
          errorMaxLines: 4,
        ),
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

/// A heading inside a detail page, with an optional action on the right.
class SectionHeader extends StatelessWidget {
  const SectionHeader(this.text, {super.key, this.action});

  final String text;
  final Widget? action;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 20, 8, 4),
      child: Row(
        children: [
          Expanded(
            child: Text(text, style: theme.textTheme.titleSmall?.copyWith(color: theme.colorScheme.primary)),
          ),
          ?action,
        ],
      ),
    );
  }
}

/// A label and its value on a detail page.
class DetailRow extends StatelessWidget {
  const DetailRow(this.label, this.value, {super.key});

  final String label;
  final Widget value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 6),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(
            width: 130,
            child: Text(label, style: theme.textTheme.bodyMedium?.copyWith(color: theme.colorScheme.outline)),
          ),
          Expanded(
            child: DefaultTextStyle.merge(style: theme.textTheme.bodyLarge, child: value),
          ),
        ],
      ),
    );
  }
}

/// A save button that shows progress while busy.
class BusyButton extends StatelessWidget {
  const BusyButton({super.key, required this.busy, required this.onPressed, required this.label});

  final bool busy;
  final VoidCallback? onPressed;
  final String label;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: busy ? null : onPressed,
    child: busy ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)) : Text(label),
  );
}

/// A date filter field: shows [value] and opens a picker on tap; with
/// [onClear], a clear button replaces the calendar icon.
class DateFieldChip extends StatelessWidget {
  const DateFieldChip({super.key, required this.label, required this.value, required this.onTap, this.onClear});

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
