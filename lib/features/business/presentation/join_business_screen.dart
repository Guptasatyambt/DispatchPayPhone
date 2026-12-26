import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/api/idempotency.dart';
import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/design.dart';
import '../../master_data/presentation/common.dart';
import '../data/business_commands.dart';
import '../data/invite_links.dart';

/// Joins a business with an invitation: a link that opened the app (filled
/// in, the user confirms) or a link or code pasted by hand.
class JoinBusinessScreen extends ConsumerStatefulWidget {
  const JoinBusinessScreen({super.key});

  @override
  ConsumerState<JoinBusinessScreen> createState() => _JoinBusinessScreenState();
}

class _JoinBusinessScreenState extends ConsumerState<JoinBusinessScreen> {
  late final TextEditingController _invite;
  late final bool _fromLink;
  final _key = CommandKey();
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final pending = ref.read(pendingInviteProvider);
    _fromLink = pending != null;
    _invite = TextEditingController(text: pending ?? '');
  }

  @override
  void dispose() {
    _invite.dispose();
    super.dispose();
  }

  Future<void> _paste() async {
    final data = await Clipboard.getData(Clipboard.kTextPlain);
    final text = data?.text?.trim();
    if (text == null || text.isEmpty) return;
    setState(() {
      _invite.text = text;
      _error = null;
    });
  }

  void _leave() {
    ref.read(pendingInviteProvider.notifier).dismiss();
    if (context.canPop()) {
      context.pop();
    } else {
      context.go('/businesses');
    }
  }

  Future<void> _join() async {
    final l10n = context.l10n;
    if (_invite.text.trim().isEmpty) {
      setState(() => _error = l10n.joinRequired);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      final name = await ref.read(businessCommandsProvider).join(_invite.text, _key);
      ref.read(pendingInviteProvider.notifier).dismiss();
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.joinSuccess(name))));
      context.go('/home');
    } on Object catch (error) {
      final failure = AppFailure.from(error);
      if (failure.kind != FailureKind.network && failure.kind != FailureKind.timeout) _key.reset();
      if (mounted) {
        setState(
          () => _error = failure.kind == FailureKind.notFound
              // The backend does not say whether the token is unknown or meant for another number.
              ? l10n.joinNotFound
              : failure.fieldMessages['token'] ?? failureMessage(l10n, failure),
        );
      }
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    // Another link tapped while this screen is open replaces the text.
    ref.listen(pendingInviteProvider, (_, next) {
      if (next != null && next != _invite.text) {
        setState(() {
          _invite.text = next;
          _error = null;
        });
      }
    });
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        if (didPop) ref.read(pendingInviteProvider.notifier).dismiss();
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l10n.joinTitle),
          leading: IconButton(icon: const Icon(Icons.close), tooltip: l10n.commonCancel, onPressed: _leave),
        ),
        body: Column(
          children: [
            Expanded(
              child: ListView(
                padding: designPagePadding,
                children: [
                  FormSection(
                    help: _fromLink ? l10n.joinFromLinkHelp : l10n.joinHelp,
                    children: [
                      TextField(
                        controller: _invite,
                        enabled: !_busy,
                        autofocus: !_fromLink,
                        maxLength: inviteMaxLength,
                        minLines: 1,
                        maxLines: 4,
                        keyboardType: TextInputType.url,
                        autocorrect: false,
                        enableSuggestions: false,
                        decoration: InputDecoration(
                          labelText: l10n.joinLinkLabel,
                          prefixIcon: const Icon(Icons.link),
                          errorText: _error,
                          errorMaxLines: 4,
                          suffixIcon: IconButton(
                            icon: const Icon(Icons.content_paste),
                            tooltip: l10n.joinPaste,
                            onPressed: _busy ? null : _paste,
                          ),
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
            FormSubmitBar(
              child: BusyButton(busy: _busy, onPressed: _join, label: l10n.joinAction),
            ),
          ],
        ),
      ),
    );
  }
}
