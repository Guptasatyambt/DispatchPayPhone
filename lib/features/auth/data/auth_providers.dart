import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/models/revoke_request.dart';
import '../../../core/api/generated/models/revoke_request_scope.dart';
import '../../../core/auth/session_controller.dart';
import '../../../core/errors/app_failure.dart';

enum SignOutScope { thisDevice, allDevices }

/// Signs out on the backend, then locally.
///
/// - This device: the backend call is best effort. Signing out must work
///   offline; the tokens are deleted from the phone either way.
/// - All devices: the backend must confirm, otherwise the user would be told
///   their other phones are signed out when they are not. On failure the user
///   stays signed in and sees the error.
class SignOutService {
  SignOutService(this._ref);

  final Ref _ref;

  Future<void> signOut(SignOutScope scope) async {
    final api = _ref.read(apiProvider).m01IdentityAccess;
    final request = RevokeRequest(
      scope: scope == SignOutScope.allDevices ? RevokeRequestScope.all : RevokeRequestScope.current,
    );
    if (scope == SignOutScope.allDevices) {
      await api.sessionRevoke(body: request);
    } else {
      try {
        await api.sessionRevoke(body: request);
      } on Object catch (error) {
        final failure = AppFailure.from(error);
        if (failure.kind == FailureKind.cancelled) rethrow;
      }
    }
    await _ref.read(sessionControllerProvider.notifier).signOut();
  }
}

final signOutServiceProvider = Provider<SignOutService>(SignOutService.new);
