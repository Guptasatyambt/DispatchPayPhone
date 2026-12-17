import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../api/api_client.dart';
import '../api/generated/models/me_response.dart';
import '../api/generated/models/membership_summary.dart';
import '../api/generated/models/membership_summary_role.dart';
import '../api/generated/models/permissions_response.dart';
import '../api/generated/models/permissions_response_role.dart';
import '../auth/session_controller.dart';
import '../errors/app_failure.dart';
import '../features/feature_registry.dart';
import '../sync/offline_copy.dart';
import 'selected_business.dart';

/// Membership status the backend uses for a member who may work in the business.
const membershipActive = 'ACTIVE';

extension MembershipSummaryX on MembershipSummary {
  bool get isActive => status == membershipActive;
  bool get isOwner => role == MembershipSummaryRole.owner;
}

/// The signed-in user and the businesses they belong to (`GET /v1/iam/me`).
/// Refetched for every new user; invalidate it after creating or joining a
/// business.
final meProvider = FutureProvider<MeResponse>((ref) async {
  final userId = ref.watch(sessionControllerProvider.select((s) => s.session?.userId));
  if (userId == null) throw const AppFailure(kind: FailureKind.unauthenticated);
  final api = ref.watch(apiProvider).m01IdentityAccess;
  // Offline, the businesses known from last time still open.
  return withOfflineCopy(
    ref,
    key: 'iam.me',
    fetch: api.accessMe,
    toJson: (me) => me.toJson(),
    fromJson: MeResponse.fromJson,
  );
}, retry: noAutomaticRetry);

/// What the member may do in the selected business.
class BusinessAccess {
  const BusinessAccess({
    required this.businessId,
    required this.businessName,
    required this.isOwner,
    required this.permissions,
    required this.allGodowns,
    required this.godownIds,
    this.membershipId,
  });

  final String businessId;
  final String businessName;
  final bool isOwner;

  /// Permission codes, as the backend names them.
  final Set<String> permissions;
  final bool allGodowns;
  final Set<String> godownIds;

  /// The member's own membership, e.g. to tell what they created themselves.
  final String? membershipId;

  bool has(String permission) => isOwner || permissions.contains(permission);

  bool canSee(AppFeature feature) {
    if (feature.ownerOnly) return isOwner;
    if (isOwner || feature.anyOf.isEmpty) return true;
    return feature.anyOf.any(permissions.contains);
  }

  /// Whether the member may use at least one built feature of [section]; a
  /// section with only future features, or none the member holds, is hidden.
  bool canUse(NavSection section) => AppFeature.values.any((f) => f.section == section && f.available && canSee(f));

  /// The bottom tabs this member sees, in order; the first is Home.
  List<NavSection> get bottomTabs => NavSection.bottomTabs.where(canUse).toList();

  /// Where [section]'s tab leads: Home for the first tab, its hub otherwise.
  String hubPathOf(NavSection section) {
    final tabs = bottomTabs;
    return tabs.isNotEmpty && tabs.first == section ? '/home' : section.hubPath;
  }

  /// A worker who has joined but has not been given any access yet.
  bool get awaitingAccess => !isOwner && permissions.isEmpty;
}

/// Access in the selected business, or null when none is selected.
///
/// A membership that is suspended or gone fails with
/// `MEMBERSHIP_SUSPENDED` / `NOT_FOUND`; the shell then forgets the selection
/// and returns to the business list.
final businessAccessProvider = FutureProvider<BusinessAccess?>((ref) async {
  final businessId = ref.watch(selectedBusinessProvider);
  if (businessId == null) return null;

  final me = await ref.watch(meProvider.future);
  final membership = me.memberships?.where((m) => m.businessId == businessId).firstOrNull;
  if (membership == null) throw const AppFailure(kind: FailureKind.notFound, code: ErrorCodes.notFound);
  if (!membership.isActive) {
    throw const AppFailure(kind: FailureKind.forbidden, code: ErrorCodes.membershipSuspended);
  }

  final api = ref.watch(apiProvider).m01IdentityAccess;
  final access = await withOfflineCopy(
    ref,
    key: 'iam.permissions',
    businessId: businessId,
    fetch: api.accessPermissions,
    toJson: (p) => p.toJson(),
    fromJson: PermissionsResponse.fromJson,
  );
  if (access.businessId != null && access.businessId != businessId) {
    // The selection changed while this was in flight; the newer request wins.
    throw const AppFailure(kind: FailureKind.cancelled);
  }
  return BusinessAccess(
    businessId: businessId,
    businessName: membership.businessName ?? '',
    isOwner: access.role == PermissionsResponseRole.owner,
    permissions: {...?access.permissions?.map((p) => p.json).nonNulls},
    allGodowns: access.godownScope?.all ?? false,
    godownIds: {...?access.godownScope?.godownIds},
    membershipId: access.membershipId,
  );
}, retry: noAutomaticRetry);

/// Whether this failure means the selected business can no longer be used.
bool isLostMembership(Object error) {
  final failure = AppFailure.from(error);
  return failure.code == ErrorCodes.membershipSuspended || failure.kind == FailureKind.notFound;
}

/// For providers that fail for reasons a retry does not fix (signed out,
/// suspended, not found) or whose screens offer Retry: no automatic retry.
Duration? noAutomaticRetry(int retryCount, Object error) => null;
