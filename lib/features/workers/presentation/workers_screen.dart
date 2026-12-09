import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/invitation_created_response.dart';
import '../../../core/api/generated/models/worker_summary.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/paged_list.dart';
import '../../../core/ui/value_text.dart';
import '../../auth/data/email_sign_in.dart';
import '../../master_data/presentation/common.dart';
import '../data/sent_invitations.dart';
import '../data/worker_repository.dart';
import 'invitation_share_screen.dart';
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
    final invitation = await showTextEntryDialog<InvitationCreatedResponse>(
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
    final sent = await ref.read(sentInvitationsProvider.notifier).add(invitation);
    if (!mounted) return;
    await pushPage<void>(context, InvitationShareScreen(invitation: sent, justSent: true));
  }

  /// Loads a page of workers and forgets invitations to those who joined.
  Future<PageChunk<WorkerSummary>> _load(String? next) async {
    final chunk = await ref.read(workerRepositoryProvider).workers(next);
    await ref.read(sentInvitationsProvider.notifier).joined([for (final w in chunk.items) ?w.email]);
    return chunk;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final waiting = ref.watch(sentInvitationsProvider).length;
    return Scaffold(
      body: Column(
        children: [
          if (waiting > 0) ...[
            ListTile(
              leading: const Icon(Icons.schedule_send_outlined),
              title: Text(l10n.workerInvitesWaiting(waiting)),
              subtitle: Text(l10n.workerInvitesWaitingHelp),
              trailing: const Icon(Icons.chevron_right),
              onTap: () => pushPage<void>(context, const SentInvitationsScreen()),
            ),
            const Divider(height: 1),
          ],
          Expanded(
            child: PagedListView<WorkerSummary>(
              key: _list,
              loader: _load,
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
                  trailing: StatusChip(
                    label: workerStatusLabel(l10n, worker.status),
                    tone: workerStatusTone(worker.status),
                  ),
                  onTap: () => _open(worker),
                );
              },
            ),
          ),
        ],
      ),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _invite,
        icon: const Icon(Icons.person_add_alt),
        label: Text(l10n.workerInvite),
      ),
    );
  }
}
