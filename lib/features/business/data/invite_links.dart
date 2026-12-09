import 'dart:async';

import 'package:app_links/app_links.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

/// Whether [uri] is an invitation to join a business.
///
/// - `dispatchpay://invite?token=…`: opens the app today.
/// - `https://<domain>/invite…`: once the domain serves `assetlinks.json` and
///   the manifest lists it (Android App Links).
///
/// The app never takes the link apart: the backend accepts the whole link as
/// well as the bare token, so its format can change without an app update.
bool isInviteLink(Uri uri) {
  if (uri.scheme == 'dispatchpay') return uri.host == 'invite';
  if (uri.scheme == 'https') return uri.pathSegments.contains('invite');
  return false;
}

/// Links the phone hands to the app, including the one that launched it.
final incomingLinksProvider = Provider<Stream<Uri>>((ref) => AppLinks().uriLinkStream);

/// An invitation link that arrived and has not been accepted or dismissed.
/// It waits here through sign-in; the router then opens the join screen.
class PendingInviteController extends Notifier<String?> {
  @override
  String? build() {
    final subscription = ref.watch(incomingLinksProvider).listen(
      (uri) {
        if (isInviteLink(uri)) state = uri.toString();
      },
      // A missing plugin (tests, unsupported platform) only means no links arrive.
      onError: (Object _) {},
    );
    ref.onDispose(subscription.cancel);
    return null;
  }

  void dismiss() => state = null;
}

final pendingInviteProvider = NotifierProvider<PendingInviteController, String?>(PendingInviteController.new);
