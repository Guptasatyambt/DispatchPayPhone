import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/models/accept_invitation_request.dart';
import '../../../core/api/generated/models/create_business_request.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';

/// Longest business name the backend accepts.
const businessNameMaxLength = 120;

/// Longest invite link or token the backend accepts.
const inviteMaxLength = 512;

/// Creating and joining a business. Either way the user ends up working in
/// that business.
class BusinessCommands {
  BusinessCommands(this._ref);

  final Ref _ref;

  /// Creates a business owned by the user (timezone: the backend's default,
  /// Asia/Kolkata) and selects it. Returns its id.
  Future<String> create(String name, CommandKey key) async {
    final body = CreateBusinessRequest(name: name.trim());
    final created = await _ref
        .read(apiProvider)
        .m01IdentityAccess
        .businessCreate(body: body, idempotencyKey: key.keyFor(body.toJson()));
    await _enter(created.id!);
    return created.id!;
  }

  /// Accepts an invitation (the whole link or just its token) and selects the
  /// business. Returns its name.
  Future<String> join(String linkOrToken, CommandKey key) async {
    final body = AcceptInvitationRequest(token: linkOrToken.trim());
    final accepted = await _ref
        .read(apiProvider)
        .m01IdentityAccess
        .invitationAccept(body: body, idempotencyKey: key.keyFor(body.toJson()));
    await _enter(accepted.businessId!);
    return accepted.businessName ?? '';
  }

  Future<void> _enter(String businessId) async {
    _ref.invalidate(meProvider);
    await _ref.read(selectedBusinessProvider.notifier).select(businessId);
  }
}

final businessCommandsProvider = Provider<BusinessCommands>(BusinessCommands.new);
