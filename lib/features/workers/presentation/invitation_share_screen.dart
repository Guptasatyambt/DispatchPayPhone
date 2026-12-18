import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:share_plus/share_plus.dart';

import '../../../core/format/local_date.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../../../core/ui/brand.dart';
import '../../../core/ui/dashboard.dart';
import '../../../core/ui/design.dart';
import '../../imports/data/import_repository.dart' show linkOpenerProvider;
import '../../master_data/presentation/common.dart';
import '../../payments/presentation/claims_screen.dart';
import '../data/sent_invitations.dart';

/// Opens the phone's share sheet with [text], for any app the owner has.
final shareSheetProvider = Provider<Future<void> Function({required String text, required String subject})>(
  (ref) =>
      ({required text, required subject}) => SharePlus.instance.share(ShareParams(text: text, subject: subject)),
);

/// The link of an invitation and ways to send it: WhatsApp, SMS, email,
/// copying it, or any other app through the share sheet. The backend has
/// already emailed it; this is for owners whose workers live on WhatsApp.
class InvitationShareScreen extends ConsumerWidget {
  const InvitationShareScreen({super.key, required this.invitation, this.justSent = false});

  final SentInvitation invitation;

  /// Opened right after inviting, rather than from the waiting invitations.
  final bool justSent;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final theme = Theme.of(context);
    final locale = Localizations.localeOf(context).toLanguageTag();
    final expires = invitation.expiresAt;
    final expiresText = expires == null ? '' : LocalDate.fromDateTime(expires.toLocal()).format(locale);
    final hasLink = invitation.link.isNotEmpty;
    final message = l10n.workerInviteMessage(invitation.businessName, invitation.email, invitation.link, expiresText);
    final subject = l10n.workerInviteSubject(invitation.businessName);

    Future<void> open(Uri uri) async {
      var opened = false;
      try {
        opened = await ref.read(linkOpenerProvider)(uri);
      } on Object {
        opened = false;
      }
      if (!opened && context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.workerInviteNoApp)));
      }
    }

    Future<void> copy() async {
      await Clipboard.setData(ClipboardData(text: invitation.link));
      if (context.mounted) {
        ScaffoldMessenger.of(context)
          ..hideCurrentSnackBar()
          ..showSnackBar(SnackBar(content: Text(l10n.workerInviteLinkCopied)));
      }
    }

    final text = Uri.encodeComponent(message);
    final channels = [
      _Channel(Icons.chat_outlined, l10n.workerShareWhatsApp, () => open(Uri.parse('https://wa.me/?text=$text'))),
      _Channel(Icons.sms_outlined, l10n.workerShareSms, () => open(Uri.parse('sms:?body=$text'))),
      _Channel(
        Icons.email_outlined,
        l10n.workerShareEmail,
        () => open(Uri.parse('mailto:${invitation.email}?subject=${Uri.encodeComponent(subject)}&body=$text')),
      ),
      _Channel(Icons.copy, l10n.workerShareCopy, copy),
      _Channel(
        Icons.share_outlined,
        l10n.workerShareMore,
        () => ref.read(shareSheetProvider)(text: message, subject: subject),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: Text(justSent ? l10n.workerInviteSentTitle : l10n.workerInviteShareTitle)),
      body: ListView(
        padding: designPagePadding,
        children: [
          HeroCard(
            accent: justSent ? BrandAccent.green : BrandAccent.orange,
            icon: justSent ? Icons.mark_email_read : Icons.schedule_send,
            title: justSent ? l10n.workerInviteEmailed(invitation.email) : l10n.workerInviteWaiting(invitation.email),
            meta: expiresText.isEmpty ? null : l10n.workerInviteExpires(expiresText),
          ),
          if (hasLink) ...[
            DashboardSectionTitle(l10n.workerInviteLink),
            SurfacePanel(child: SelectableText(invitation.link, style: theme.textTheme.bodyMedium)),
            DashboardSectionTitle(l10n.workerInviteSendBy),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                for (final c in channels)
                  OutlinedButton.icon(onPressed: c.onPressed, icon: Icon(c.icon), label: Text(c.label)),
              ],
            ),
            const SizedBox(height: 16),
            InfoBanner(text: l10n.workerInviteOnlyThem(invitation.email), inset: false),
          ],
          if (justSent) ...[
            const SizedBox(height: 8),
            InfoBanner(text: l10n.workerInviteNoAccessYet, inset: false),
            const SizedBox(height: 24),
            FilledButton(onPressed: () => Navigator.of(context).pop(), child: Text(l10n.commonDone)),
          ],
        ],
      ),
    );
  }
}

class _Channel {
  const _Channel(this.icon, this.label, this.onPressed);

  final IconData icon;
  final String label;
  final VoidCallback onPressed;
}

/// Invitations sent from this phone that nobody has used yet, to share again.
class SentInvitationsScreen extends ConsumerWidget {
  const SentInvitationsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final locale = Localizations.localeOf(context).toLanguageTag();
    final invitations = ref.watch(sentInvitationsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(l10n.workerInvitesTitle)),
      body: invitations.isEmpty
          ? EmptyView(message: l10n.workerInvitesEmpty, icon: Icons.schedule_send_outlined)
          : ListView(
              padding: designListPadding,
              children: [
                InfoBanner(text: l10n.workerInvitesHelp, inset: false),
                const SizedBox(height: 12),
                for (final invitation in invitations)
                  DashboardRow(
                    icon: Icons.schedule_send,
                    accent: BrandAccent.orange,
                    title: invitation.email,
                    subtitle: invitation.expiresAt == null
                        ? null
                        : l10n.workerInviteExpires(
                            LocalDate.fromDateTime(invitation.expiresAt!.toLocal()).format(locale),
                          ),
                    trailing: const Icon(Icons.share_outlined),
                    onTap: () => pushPage<void>(context, InvitationShareScreen(invitation: invitation)),
                  ),
              ],
            ),
    );
  }
}
