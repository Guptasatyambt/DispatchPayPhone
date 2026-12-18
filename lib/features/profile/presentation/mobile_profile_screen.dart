import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../core/errors/app_failure.dart';
import '../../../core/errors/failure_messages.dart';
import '../../../core/l10n/l10n.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/ui/design.dart';
import '../../auth/data/auth_providers.dart';
import '../../auth/presentation/sign_out.dart';
import '../../master_data/presentation/common.dart';
import '../data/mobile_number.dart';
import '../data/profile.dart';

/// Adds or changes the user's mobile number. Required once after sign-up
/// (the router keeps the user here until it is saved); also opened from
/// Settings to change it. The number is not verified.
class MobileProfileScreen extends ConsumerStatefulWidget {
  const MobileProfileScreen({super.key});

  @override
  ConsumerState<MobileProfileScreen> createState() => _MobileProfileScreenState();
}

class _MobileProfileScreenState extends ConsumerState<MobileProfileScreen> {
  final _controller = TextEditingController();
  bool _busy = false;
  String? _error;

  @override
  void initState() {
    super.initState();
    final current = ref.read(meProvider).value?.mobile;
    _controller.text = current == null ? '' : IndianMobile.tryParse(current)?.national ?? '';
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  Future<void> _save() async {
    final l10n = context.l10n;
    final mobile = IndianMobile.tryParse(_controller.text);
    if (mobile == null) {
      setState(() => _error = l10n.profileMobileInvalid);
      return;
    }
    setState(() {
      _busy = true;
      _error = null;
    });
    try {
      await saveMobile(ref, mobile);
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(l10n.profileMobileSaved)));
      if (context.canPop()) {
        context.pop();
      } else {
        context.go('/businesses');
      }
    } on Object catch (error) {
      final failure = AppFailure.from(error);
      if (mounted) setState(() => _error = failure.fieldMessages['mobile'] ?? failureMessage(l10n, failure));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = context.l10n;
    final required = ref.watch(profileIncompleteProvider);
    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.settingsMobile),
        automaticallyImplyLeading: !required,
        actions: [
          // Someone stuck here (for example on a borrowed phone) can still leave.
          if (required)
            PopupMenuButton<SignOutScope>(
              onSelected: (scope) => confirmAndSignOut(context, ref, scope),
              itemBuilder: (_) => [
                PopupMenuItem(value: SignOutScope.thisDevice, child: Text(l10n.settingsSignOut)),
                PopupMenuItem(value: SignOutScope.allDevices, child: Text(l10n.settingsSignOutAll)),
              ],
            ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: ListView(
              padding: designPagePadding,
              children: [
                FormSection(
                  title: l10n.profileMobileTitle,
                  help: l10n.profileMobileHelp,
                  children: [
                    TextField(
                      controller: _controller,
                      autofocus: true,
                      enabled: !_busy,
                      keyboardType: TextInputType.phone,
                      textInputAction: TextInputAction.done,
                      autofillHints: const [AutofillHints.telephoneNumberNational],
                      inputFormatters: [FilteringTextInputFormatter.digitsOnly, LengthLimitingTextInputFormatter(10)],
                      decoration: InputDecoration(
                        labelText: l10n.profileMobileLabel,
                        prefixIcon: const Icon(Icons.phone_android),
                        prefixText: '+91 ',
                        errorText: _error,
                        errorMaxLines: 3,
                      ),
                      onSubmitted: (_) => _save(),
                    ),
                  ],
                ),
              ],
            ),
          ),
          FormSubmitBar(
            child: BusyButton(busy: _busy, onPressed: _save, label: l10n.profileMobileSave),
          ),
        ],
      ),
    );
  }
}
