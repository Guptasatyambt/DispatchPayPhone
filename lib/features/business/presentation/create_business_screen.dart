import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../data/business_commands.dart';

/// Registers a new business owned by the user, then opens it.
class CreateBusinessScreen extends ConsumerStatefulWidget {
  const CreateBusinessScreen({super.key});

  @override
  ConsumerState<CreateBusinessScreen> createState() => _CreateBusinessScreenState();
}

class _CreateBusinessScreenState extends ConsumerState<CreateBusinessScreen> {
  final _name = TextEditingController();
  // One key per form: a retry after a lost response cannot create a second business.
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  @override
  void dispose() {
    _name.dispose();
    super.dispose();
  }

  Future<void> _submit() async {
    final l10n = context.l10n;
    if (_name.text.trim().isEmpty) {
      setState(() => _error = l10n.businessNameRequired);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await ref.read(businessCommandsProvider).create(_name.text, _key);
      if (mounted) context.go('/home');
    } on Object catch (error) {
      final failure = AppFailure.from(error);
      if (failure.kind != FailureKind.network && failure.kind != FailureKind.timeout) _key.reset();
      if (mounted) {
        setState(() => _error = failure.fieldMessages['name'] ?? failureMessage(l10n, failure));
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    return Scaffold(
      appBar: AppBar(title: Text(l10n.businessCreate)),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          Text(l10n.businessNameHelp),
          const SizedBox(height: 16),
          TextField(
            controller: _name,
            autofocus: true,
            enabled: !_busy,
            maxLength: businessNameMaxLength,
            textCapitalization: TextCapitalization.words,
            textInputAction: TextInputAction.done,
            onSubmitted: (_) => _submit(),
            decoration: InputDecoration(
              labelText: l10n.businessNameLabel,
              border: const OutlineInputBorder(),
              errorText: _error,
              errorMaxLines: 3,
            ),
          ),
          const SizedBox(height: 16),
          FilledButton(
            onPressed: _busy ? null : _submit,
            child: _busy
                ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2))
                : Text(l10n.businessCreateAction),
          ),
        ],
      ),
    );
  }
}
