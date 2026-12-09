import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../../../core/api/api_client.dart';
import '../../../core/api/generated/clients/m01_identity_access_client.dart';
import '../../../core/api/generated/models/create_invitation_request.dart';
import '../../../core/api/generated/models/godown_view.dart';
import '../../../core/api/generated/models/godowns_request.dart';
import '../../../core/api/generated/models/grants_request.dart';
import '../../../core/api/generated/models/invitation_created_response.dart';
import '../../../core/api/generated/models/worker_detail.dart';
import '../../../core/api/generated/models/worker_detail_permissions.dart';
import '../../../core/api/generated/models/worker_summary.dart';
import '../../../core/api/idempotency.dart';
import '../../../core/tenancy/business_access.dart';
import '../../../core/tenancy/selected_business.dart';
import '../../../core/ui/paged_list.dart';
import '../../master_data/data/master_data_repository.dart';
import 'permission_catalog.dart';

/// Membership statuses.
const workerActive = 'ACTIVE';
const workerSuspended = 'SUSPENDED';

/// The owner's management of workers (backend module M01, owner only):
/// invitations, grants, godown scope, suspension and reactivation. Every
/// access change carries the worker's authorization `version`, so a change
/// based on an outdated view is refused instead of overwriting another.
class WorkerRepository {
  WorkerRepository(this._api, this._masterData);

  final M01IdentityAccessClient _api;
  final MasterDataRepository _masterData;

  static const pageSize = 30;

  Future<PageChunk<WorkerSummary>> workers(String? next) async {
    final page = int.parse(next ?? '0');
    final result = await _api.workerList(page: page, size: pageSize);
    return PageChunk.fromPage(result.items ?? const [], page: page, totalPages: result.totalPages ?? 0);
  }

  Future<WorkerDetail> worker(String membershipId) => _api.workerGet(id: membershipId);

  /// Emails an invitation and returns its link for the owner to share too;
  /// inviting the same email again replaces the
  /// earlier invitation, so only the newest link works.
  Future<InvitationCreatedResponse> invite(String email, CommandKey key) {
    final body = CreateInvitationRequest(email: email.trim());
    return _api.invitationCreate(body: body, idempotencyKey: key.keyFor(body.toJson()));
  }

  Future<WorkerDetail> replacePermissions(WorkerDetail worker, Set<String> grants, CommandKey key) {
    final body = GrantsRequest(permissions: inCatalogOrder(grants), version: worker.version!);
    return _api.workerReplacePermissions(
      id: worker.membershipId!,
      body: body,
      idempotencyKey: key.keyFor(['permissions', worker.membershipId, body.toJson()]),
    );
  }

  Future<WorkerDetail> replaceGodowns(WorkerDetail worker, Set<String> godownIds, CommandKey key) {
    final body = GodownsRequest(godownIds: godownIds.toList()..sort(), version: worker.version!);
    return _api.workerReplaceGodowns(
      id: worker.membershipId!,
      body: body,
      idempotencyKey: key.keyFor(['godowns', worker.membershipId, body.toJson()]),
    );
  }

  /// Takes away the worker's access to this business at once. Repeating it
  /// changes nothing, so it needs no idempotency key.
  Future<WorkerDetail> suspend(WorkerDetail worker) => _api.workerSuspend(id: worker.membershipId!);

  /// Lets a suspended worker back in with exactly [grants], reviewed by the
  /// owner: grants from before the suspension are kept only if listed.
  Future<WorkerDetail> reactivate(WorkerDetail worker, Set<String> grants, CommandKey key) {
    final body = GrantsRequest(permissions: inCatalogOrder(grants), version: worker.version!);
    return _api.workerReactivate(
      id: worker.membershipId!,
      body: body,
      idempotencyKey: key.keyFor(['reactivate', worker.membershipId, body.toJson()]),
    );
  }

  /// Every godown of the business (the owner sees all), for choosing scope.
  Future<List<GodownView>> allGodowns() async {
    final all = <GodownView>[];
    String? next;
    do {
      final chunk = await _masterData.godowns(next);
      all.addAll(chunk.items);
      next = chunk.next;
    } while (next != null);
    return all;
  }
}

final workerRepositoryProvider = Provider<WorkerRepository>(
  (ref) => WorkerRepository(ref.watch(apiProvider).m01IdentityAccess, ref.watch(masterDataRepositoryProvider)),
);

/// One worker, reloaded for each business.
final workerProvider = FutureProvider.family<WorkerDetail, String>((ref, id) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(workerRepositoryProvider).worker(id);
}, retry: noAutomaticRetry);

/// The business's godowns, for showing and choosing a worker's scope.
final allGodownsProvider = FutureProvider<List<GodownView>>((ref) {
  ref.watch(selectedBusinessProvider);
  return ref.watch(workerRepositoryProvider).allGodowns();
}, retry: noAutomaticRetry);

extension WorkerGrants on WorkerDetail {
  /// The worker's grants as permission codes.
  Set<String> get grants => {for (final p in permissions ?? const <WorkerDetailPermissions>[]) ?p.json};
}
