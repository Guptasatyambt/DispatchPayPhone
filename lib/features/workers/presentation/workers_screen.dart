import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/invitation_created.dart';
import '../../../core/api/generated/models/worker_summary.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../auth/data/email_sign_in.dart';
import '../../master_data/presentation/common.dart';
import '../data/worker_repository.dart';
import 'worker_detail_screen.dart';
import 'worker_texts.dart';

/// The business's workers, for the owner: who has joined, their status, and
/// inviting someone new by email.
class WorkersScreen extends ConsumerStatefulWidget {
  const WorkersScreen({super.key});

  @override
  ConsumerState<WorkersScreen> createState() => _WorkersScreenState();
}

class _WorkersScreenState extends ConsumerState<WorkersScreen> {
  final _list = GlobalKey<PagedListViewState<WorkerSummary>>();

  Future<void> _open(WorkerSummary worker) async {
    await pushPage<void>(context, WorkerDetailScreen(membershipId: worker.membershipId!));
    await _list.currentState?.refresh();
  }

  Future<void> _invite() async {
    final l10n = context.l10n;
    final repository = ref.read(workerRepositoryProvider);
    final key = CommandKey();
    final invitation = await showTextEntryDialog<InvitationCreated>(
      context: context,
      title: l10n.workerInvite,
      label: l10n.workerInviteEmail,
      helper: l10n.workerInviteHelp,
      maxLength: EmailAddress.maxLength,
      field: 'email',
      keyboardType: TextInputType.emailAddress,
      inputFormatters: [FilteringTextInputFormatter.deny(RegExp(r'\s'))],
      validate: (value) => EmailAddress.tryParse(value) == null ? l10n.signInEmailInvalid : null,
      submit: (email) async {
        try {
          final sent = await repository.invite(email, key);
          key.reset();
          return sent;
        } on Object catch (error) {
          if (!outcomeUnknown(error)) key.reset();
          rethrow;
        }
      },
    );
    if (invitation == null || !mounted) return;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final expires = invitation.expiresAt;
    await showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        icon: const Icon(Icons.mark_email_read_outlined),
        title: Text(l10n.workerInviteSentTitle),
        content: Text(
          l10n.workerInviteSent(
            invitation.email ?? '',
            expires == null ? '' : LocalDate.fromDateTime(expires.toLocal()).format(locale),
          ),
        ),
        actions: [FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonOk))],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final repository = ref.read(workerRepositoryProvider);
    final locale = Localizations.localeOf(context).toLanguageTag();
    return Scaffold(
      body: PagedListView<WorkerSummary>(
        key: _list,
        loader: repository.workers,
        emptyMessage: l10n.workersEmpty,
        itemBuilder: (context, worker) {
          final joined = worker.joinedAt;
          return ListTile(
            leading: const CircleAvatar(child: Icon(Icons.person_outline)),
            title: Text(worker.email ?? worker.mobile ?? ''),
            subtitle: Text(
              [
                ?worker.mobile,
                if (joined != null) l10n.workerJoined(LocalDate.fromDateTime(joined.toLocal()).format(locale)),
              ].join(' · '),
            ),
            trailing: StatusChip(label: workerStatusLabel(l10n, worker.status), tone: workerStatusTone(worker.status)),
            onTap: () => _open(worker),
          );
        },
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _invite,
        icon: const Icon(Icons.person_add_alt),
        label: Text(l10n.workerInvite),
      ),
    );
  }
}
