import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../auth/session_controller.dart';
import '../l10n/l10n.dart';

/// The business the user is working in. Business-scoped requests carry it as
/// `X-Business-Id`; providers that hold business data watch it, so switching
/// business discards their state instead of showing another tenant's records.
///
/// The choice is remembered per user on this phone, so signing in again opens
/// the same business. It follows the session: with nobody signed in it is
/// null, and another user on the same phone never inherits it.
class SelectedBusinessController extends Notifier<String?> {
  static String prefKey(String userId) => 'tenancy.business.$userId';

  String? _userId;

  @override
  String? build() {
    _userId = ref.watch(sessionControllerProvider.select((s) => s.session?.userId));
    final userId = _userId;
    if (userId == null) return null;
    return ref.read(sharedPreferencesProvider).getString(prefKey(userId));
  }

  Future<void> select(String businessId) async {
    final userId = _userId;
    if (userId == null) return;
    state = businessId;
    await ref.read(sharedPreferencesProvider).setString(prefKey(userId), businessId);
  }

  /// Forgets the choice, for example when the membership was suspended.
  Future<void> clear() async {
    final userId = _userId;
    state = null;
    if (userId != null) await ref.read(sharedPreferencesProvider).remove(prefKey(userId));
  }
}

final selectedBusinessProvider = NotifierProvider<SelectedBusinessController, String?>(SelectedBusinessController.new);
