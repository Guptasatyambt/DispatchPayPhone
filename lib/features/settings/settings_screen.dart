import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/api/api_client.dart';
import '../../core/config/app_config.dart';
import '../../core/features/feature_registry.dart';
import '../../core/l10n/l10n.dart';
import '../../core/tenancy/business_access.dart';
import '../../core/ui/future_update.dart';
import '../auth/data/auth_providers.dart';
import '../auth/presentation/sign_out.dart';
import '../dispatches/presentation/reversal_window_tile.dart';
import '../profile/data/mobile_number.dart';
import '../profile/data/profile.dart';

class SettingsScreen extends ConsumerWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = context.l10n;
    final language = ref.watch(languageProvider);
    final config = ref.watch(appConfigProvider);
    final access = ref.watch(businessAccessProvider).value;
    final me = ref.watch(meProvider).value;
    final theme = Theme.of(context);

    Widget header(String text) => Padding(
      padding: const EdgeInsets.fromLTRB(16, 24, 16, 8),
      child: Text(text, style: theme.textTheme.labelLarge?.copyWith(color: theme.colorScheme.primary)),
    );

    return ListView(
      children: [
        header(l10n.settingsLanguage),
        RadioGroup<AppLanguage?>(
          groupValue: language,
          onChanged: (value) => ref.read(languageProvider.notifier).select(value),
          child: Column(
            children: [
              RadioListTile<AppLanguage?>(value: null, title: Text(l10n.settingsLanguageSystem)),
              RadioListTile<AppLanguage?>(value: AppLanguage.english, title: Text(l10n.languageEnglish)),
              RadioListTile<AppLanguage?>(value: AppLanguage.hindi, title: Text(l10n.languageHindi)),
            ],
          ),
        ),
        const Divider(),
        ListTile(
          leading: Icon(AppFeature.offlineSync.icon),
          title: Text(AppFeature.offlineSync.label(l10n)),
          trailing: const FutureUpdateBadge(),
          onTap: () => context.go(AppFeature.offlineSync.path),
        ),
        if (access != null) ...[
          header(l10n.settingsBusiness),
          ListTile(
            leading: const Icon(Icons.storefront_outlined),
            title: Text(access.businessName),
            subtitle: Text(access.isOwner ? l10n.businessRoleOwner : l10n.businessRoleWorker),
            trailing: TextButton(onPressed: () => context.go('/businesses'), child: Text(l10n.businessSwitch)),
          ),
          if (access.isOwner) ...const [ReversalWindowTile(), NearExpiryDaysTile()],
        ],
        header(l10n.settingsAccount),
        if (me != null) ...[
          ListTile(
            leading: const Icon(Icons.alternate_email),
            title: Text(l10n.settingsEmail),
            subtitle: Text(me.email ?? ''),
          ),
          ListTile(
            leading: const Icon(Icons.phone_outlined),
            title: Text(l10n.settingsMobile),
            subtitle: Text(_mobileText(me.mobile)),
            trailing: TextButton(onPressed: () => context.push(mobileProfilePath), child: Text(l10n.settingsChange)),
          ),
        ],
        const _SignOutTile(scope: SignOutScope.thisDevice),
        const _SignOutTile(scope: SignOutScope.allDevices),
        const Divider(),
        header(l10n.settingsAbout),
        ListTile(title: Text(l10n.settingsEnvironment), subtitle: Text(config.environment.name)),
        if (config.environment != AppEnvironment.prod)
          ListTile(title: Text(l10n.settingsServer), subtitle: Text(config.apiBaseUrl.toString())),
      ],
    );
  }
}

String _mobileText(String? stored) {
  if (stored == null) return '';
  return IndianMobile.tryParse(stored)?.display ?? stored;
}

class _SignOutTile extends ConsumerStatefulWidget {
  const _SignOutTile({required this.scope});

  final SignOutScope scope;

  @override
  ConsumerState<_SignOutTile> createState() => _SignOutTileState();
}

class _SignOutTileState extends ConsumerState<_SignOutTile> {
  bool _busy = false;

  Future<void> _confirmAndSignOut() async {
    setState(() => _busy = true);
    try {
      await confirmAndSignOut(context, ref, widget.scope);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final all = widget.scope == SignOutScope.allDevices;
    return ListTile(
      leading: Icon(all ? Icons.devices_other_outlined : Icons.logout),
      title: Text(all ? l10n.settingsSignOutAll : l10n.settingsSignOut),
      trailing: _busy ? const SizedBox.square(dimension: 20, child: CircularProgressIndicator(strokeWidth: 2)) : null,
      onTap: _busy ? null : _confirmAndSignOut,
    );
  }
}
