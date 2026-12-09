import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/models/update_mobile_request.dart';
import '../../../core/tenancy/business_access.dart';
import 'mobile_number.dart';

/// Where the user adds or changes their mobile.
const mobileProfilePath = '/profile/mobile';

/// True once `/iam/me` says the profile lacks a mobile. A new account must
/// add one before any business can be used; while `/iam/me` is loading or
/// failed this stays false, so the app never blocks on an unknown answer.
final profileIncompleteProvider = Provider<bool>(
  (ref) => ref.watch(meProvider.select((me) => me.value?.profileComplete == false)),
);

/// Saves the user's mobile (not verified by the backend) and reloads
/// `/iam/me`, so everything that depends on the profile sees the change
/// before the caller moves on.
Future<void> saveMobile(WidgetRef ref, IndianMobile mobile) async {
  await ref.read(apiProvider).m01IdentityAccess.accessUpdateMobile(body: UpdateMobileRequest(mobile: mobile.e164));
  ref.invalidate(meProvider);
  await ref.read(meProvider.future);
}
