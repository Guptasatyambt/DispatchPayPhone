import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/generated/models/invitation_created_response.dart';
import '../../../core/api/generated/models/worker_summary.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/features/feature_registry.dart';
import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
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

  /// How many workers there are, from the first page.
  int? _total;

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
    if (next == null && mounted) setState(() => _total = chunk.total);
    await ref.read(sentInvitationsProvider.notifier).joined([for (final w in chunk.items) ?w.email]);
    return chunk;
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final waiting = ref.watch(sentInvitationsProvider).length;
    final total = _total;
    return DesignScaffold(
      body: PagedListView<WorkerSummary>(
        key: _list,
        loader: _load,
        emptyMessage: l10n.workersEmpty,
        separated: false,
        padding: designListPadding,
        header: ListPageHeader(
          title: AppFeature.workers.label(l10n),
          subtitle: l10n.workersListSubtitle,
          showPeriod: false,
          summary: [
            if (total != null)
              CountCard(accent: BrandAccent.purple, icon: Icons.badge, title: l10n.workersCardTotal, count: total),
            CountCard(
              accent: BrandAccent.orange,
              icon: Icons.schedule_send,
              title: l10n.workersCardInvites,
              count: waiting,
              onTap: () => pushPage<void>(context, const SentInvitationsScreen()),
            ),
          ],
        ),
        itemBuilder: (context, worker) {
          final joined = worker.joinedAt;
          return DashboardRow(
            icon: Icons.person,
            accent: worker.status == workerActive ? BrandAccent.purple : BrandAccent.navy,
            title: worker.email ?? worker.mobile ?? '',
            subtitle: [
              ?worker.mobile,
              if (joined != null) l10n.workerJoined(LocalDate.fromDateTime(joined.toLocal()).format(locale)),
            ].join(' · '),
            badge: StatusChip(label: workerStatusLabel(l10n, worker.status), tone: workerStatusTone(worker.status)),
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
