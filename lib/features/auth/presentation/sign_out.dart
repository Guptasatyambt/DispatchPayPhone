import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/l10n/l10n.dart';
import '../../../core/ui/async_views.dart';
import '../data/auth_providers.dart';

/// Asks for confirmation, then signs out. Returns false when the user
/// cancelled or signing out failed (the error is shown).
Future<bool> confirmAndSignOut(BuildContext context, WidgetRef ref, SignOutScope scope) async {
  final l10n = context.l10n;
  final all = scope == SignOutScope.allDevices;
  final confirmed = await showDialog<bool>(
    context: context,
    builder: (context) => AlertDialog(
      title: Text(all ? l10n.signOutAllConfirmTitle : l10n.signOutConfirmTitle),
      content: Text(all ? l10n.signOutAllConfirmMessage : l10n.signOutConfirmMessage),
      actions: [
        TextButton(onPressed: () => Navigator.of(context).pop(false), child: Text(l10n.commonCancel)),
        FilledButton(
          onPressed: () => Navigator.of(context).pop(true),
          child: Text(all ? l10n.settingsSignOutAll : l10n.settingsSignOut),
        ),
      ],
    ),
  );
  if (confirmed != true || !context.mounted) return false;
  try {
    await ref.read(signOutServiceProvider).signOut(scope);
    return true;
  } on Object catch (error) {
    if (context.mounted) showFailureSnackBar(context, error);
    return false;
  }
}
